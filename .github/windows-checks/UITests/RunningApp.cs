using Axe.Windows.Automation;
using FlaUI.Core;
using FlaUI.Core.AutomationElements;
using FlaUI.Core.Capturing;
using FlaUI.Core.Definitions;
using FlaUI.Core.Tools;
using FlaUI.UIA3;

namespace UITests;

/// <summary>Starts the real app and uses it through UI Automation, the way a screen reader does.</summary>
public sealed class RunningApp : IDisposable
{
    private static readonly TimeSpan Patience = TimeSpan.FromSeconds(30);
    private readonly UIA3Automation _automation = new();
    private readonly Application _app;

    public Window Window { get; }

    public RunningApp(string exe)
    {
        _app = Application.Launch(exe);
        Window = _app.GetMainWindow(_automation, TimeSpan.FromSeconds(60))
            ?? throw new InvalidOperationException("The app did not open a window.");
        if (Window.Patterns.Transform.IsSupported) Window.Patterns.Transform.Pattern.Resize(560, 620);
    }

    public AutomationElement Find(string name, ControlType type) =>
        Retry.WhileNull(() => Window.FindFirstDescendant(c => c.ByName(name).And(c.ByControlType(type))), Patience).Result
        ?? throw new AssertFailedException($"Could not find the {type} \"{name}\".");

    public void WaitForText(string text) => Find(text, ControlType.Text);

    public void WaitUntilGone(string name, ControlType type) =>
        Assert.IsTrue(
            Retry.WhileNotNull(() => Window.FindFirstDescendant(c => c.ByName(name).And(c.ByControlType(type))), Patience).Success,
            $"\"{name}\" is still there.");

    public void KeepPicture(string name)
    {
        var folder = Environment.GetEnvironmentVariable("PICTURES") ?? Path.GetTempPath();
        Directory.CreateDirectory(folder);
        Thread.Sleep(700); // Let the last animation finish.
        Capture.Element(Window).ToFile(Path.Combine(folder, name + ".png"));
    }

    /// <summary>Runs the automatic checks of Accessibility Insights for Windows.</summary>
    public void CheckAccessibility()
    {
        var config = Config.Builder.ForProcessId(_app.ProcessId).Build();
        var problems = ScannerFactory.CreateScanner(config).Scan(null).WindowScanOutputs
            .SelectMany(window => window.Errors)
            .Select(error => $"{error.Rule.ID}: {error.Rule.Description} [{string.Join(", ", error.Element.Properties.Select(p => $"{p.Key}={p.Value}"))}]")
            .ToList();
        Assert.IsEmpty(problems, string.Join(Environment.NewLine, problems));
    }

    public void Dispose()
    {
        _app.Close();
        _app.Dispose();
        _automation.Dispose();
    }
}

using System.Runtime.InteropServices;
using Axe.Windows.Automation;
using FlaUI.Core;
using FlaUI.Core.AutomationElements;
using FlaUI.Core.Capturing;
using FlaUI.Core.Definitions;
using FlaUI.Core.Exceptions;
using FlaUI.Core.Input;
using FlaUI.Core.WindowsAPI;
using FlaUI.UIA3;
using Application = FlaUI.Core.Application;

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
        Patiently(() => { Window.Patterns.Transform.Pattern.Resize(560, 620); return true; }, "resize the window");
    }

    /// <summary>
    /// Tries again while Windows is still building the window, but never hides a crash:
    /// if the app has closed, the test stops at once and says so.
    /// </summary>
    private T Patiently<T>(Func<T?> look, string what)
    {
        var end = DateTime.UtcNow + Patience;
        Exception? last = null;
        while (DateTime.UtcNow < end)
        {
            if (_app.HasExited) throw new AssertFailedException($"The app closed by itself while trying to {what}.", last!);
            try
            {
                if (look() is { } found && !found.Equals(false)) return found;
            }
            catch (Exception error) when (error is COMException or PatternNotSupportedException)
            {
                last = error;
                Console.WriteLine($"Trying again to {what}: {error.Message}");
            }
            Thread.Sleep(200);
        }
        throw new AssertFailedException($"Could not {what}.", last!);
    }

    public AutomationElement Find(string name, ControlType type) =>
        Patiently(() => Window.FindFirstDescendant(c => c.ByName(name).And(c.ByControlType(type))), $"find the {type} \"{name}\"");

    /// <summary>Typed keys go to the window in front, so this makes sure that it is ours.</summary>
    public void Focus(AutomationElement element) => Patiently(() =>
    {
        if (GetForegroundWindow() != Window.Properties.NativeWindowHandle.Value)
        {
            Keyboard.Press(VirtualKeyShort.ESCAPE); // Closes the Start menu, if it is open.
            Window.SetForeground();
        }
        element.Focus();
        Thread.Sleep(300);
        return GetForegroundWindow() == Window.Properties.NativeWindowHandle.Value && element.Properties.HasKeyboardFocus.Value;
    }, "bring the app to the front");

    public void WaitForText(string text) => Find(text, ControlType.Text);

    public void WaitUntilGone(string name, ControlType type) =>
        Patiently(() => Window.FindFirstDescendant(c => c.ByName(name).And(c.ByControlType(type))) is null, $"see \"{name}\" go away");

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

    [DllImport("user32.dll")]
    private static extern nint GetForegroundWindow();

    public void Dispose()
    {
        _app.Close();
        _app.Dispose();
        _automation.Dispose();
    }
}

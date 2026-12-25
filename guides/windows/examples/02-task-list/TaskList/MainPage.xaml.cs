using Microsoft.UI.Xaml.Automation.Peers;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Input;
using Windows.System;
using Windows.UI.Text;

namespace TaskList;

public sealed partial class MainPage : Page
{
    public TaskListViewModel ViewModel { get; } = new(new TaskStore(DatabasePath));

    public MainPage()
    {
        InitializeComponent();
        ViewModel.PropertyChanged += (_, change) =>
        {
            if (change.PropertyName != nameof(ViewModel.Message)) return;

            // Ask screen readers to read the new message.
            FrameworkElementAutomationPeer.CreatePeerForElement(MessageText)
                .RaiseAutomationEvent(AutomationEvents.LiveRegionChanged);
        };
        ViewModel.Load();
    }

    /// <summary>The tests set TASK_LIST_FOLDER, so they never touch your real list.</summary>
    private static string DatabasePath => Path.Combine(
        Environment.GetEnvironmentVariable("TASK_LIST_FOLDER")
            ?? Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "TaskListExample"),
        "tasks.db");

    public static TextDecorations StrikeIf(bool isDone) =>
        isDone ? TextDecorations.Strikethrough : TextDecorations.None;

    private void NewTaskBox_KeyDown(object sender, KeyRoutedEventArgs e)
    {
        if (e.Key != VirtualKey.Enter) return;
        ViewModel.AddCommand.Execute(null);
        e.Handled = true;
    }
}

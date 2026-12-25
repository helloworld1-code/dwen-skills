using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.Data.Sqlite;

namespace TaskList;

/// <summary>Everything the window shows and does. It knows nothing about buttons or text boxes.</summary>
public partial class TaskListViewModel(ITaskStore store) : ObservableObject
{
    public const int MaxTitle = 120;

    public ObservableCollection<TaskRow> Tasks { get; } = [];

    [ObservableProperty]
    public partial string NewTitle { get; set; } = "";

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasMessage))]
    public partial string Message { get; set; } = "";

    [ObservableProperty]
    public partial bool IsEmpty { get; set; }

    [ObservableProperty]
    public partial string LeftToDo { get; set; } = "";

    public bool HasMessage => Message.Length > 0;

    public void Load() => Try("The list could not be opened.", () =>
    {
        Tasks.Clear();
        foreach (var item in store.All()) Tasks.Add(new TaskRow(item, this));
        Count();
    });

    [RelayCommand]
    private void Add()
    {
        var title = NewTitle.Trim();
        if (title.Length == 0)
        {
            Explain("Write a task first.");
            return;
        }
        if (title.Length > MaxTitle)
        {
            Explain($"Use {MaxTitle} characters or fewer.");
            return;
        }

        // The text stays in the box unless the task is safely stored.
        Try("The task could not be saved. Try again.", () =>
        {
            Tasks.Add(new TaskRow(store.Add(title), this));
            NewTitle = "";
            Count();
        });
    }

    internal bool SetDone(TaskRow row, bool isDone) =>
        Try("The change could not be saved. Try again.", () => store.SetDone(row.Id, isDone));

    internal void Delete(TaskRow row) => Try("The task could not be deleted. Try again.", () =>
    {
        store.Delete(row.Id);
        Tasks.Remove(row);
        Count();
    });

    internal void Count()
    {
        IsEmpty = Tasks.Count == 0;
        LeftToDo = $"{Tasks.Count(task => !task.IsDone)} left to do";
    }

    /// <summary>Emptying the message first closes and reopens the bar, so screen readers read it every time.</summary>
    private void Explain(string problem)
    {
        Message = "";
        Message = problem;
    }

    private bool Try(string problem, Action change)
    {
        try
        {
            change();
            Message = "";
            return true;
        }
        catch (Exception error) when (error is SqliteException or IOException or UnauthorizedAccessException)
        {
            Explain(problem);
            return false;
        }
    }
}

/// <summary>One line in the list.</summary>
public partial class TaskRow(TaskItem item, TaskListViewModel list) : ObservableObject
{
    private bool _isDone = item.IsDone;

    public long Id { get; } = item.Id;

    public string Title { get; } = item.Title;

    public string DeleteLabel => $"Delete {Title}";

    public bool IsDone
    {
        get => _isDone;
        set
        {
            if (value == _isDone) return;
            if (list.SetDone(this, value)) _isDone = value;
            OnPropertyChanged(); // If saving failed, this puts the old tick back.
            list.Count();
        }
    }

    [RelayCommand]
    private void Delete() => list.Delete(this);

    /// <summary>Screen readers use this as the name of the line.</summary>
    public override string ToString() => Title;
}

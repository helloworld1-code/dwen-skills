using Microsoft.Data.Sqlite;

namespace TaskList.Tests;

[TestClass]
public class TaskListViewModelTests
{
    private readonly FakeStore _store = new();
    private readonly TaskListViewModel _list;

    public TaskListViewModelTests()
    {
        _list = new TaskListViewModel(_store);
        _list.Load();
    }

    private void Add(string title)
    {
        _list.NewTitle = title;
        _list.AddCommand.Execute(null);
    }

    [TestMethod]
    public void SavesATrimmedTitle()
    {
        Add("  Buy rice ");
        Assert.AreEqual("Buy rice", _store.All().Single().Title);
        Assert.AreEqual("", _list.NewTitle);
        Assert.AreEqual("1 left to do", _list.LeftToDo);
        Assert.IsFalse(_list.IsEmpty);
    }

    [TestMethod]
    public void ExplainsABadTitle()
    {
        Add("   ");
        Assert.AreEqual("Write a task first.", _list.Message);

        Add(new string('a', TaskListViewModel.MaxTitle + 1));
        Assert.AreEqual("Use 120 characters or fewer.", _list.Message);

        Add(new string('a', TaskListViewModel.MaxTitle));
        Assert.AreEqual("", _list.Message);
        Assert.HasCount(1, _list.Tasks);
    }

    [TestMethod]
    public void TicksAndDeletes()
    {
        Add("Buy rice");
        var row = _list.Tasks.Single();
        row.IsDone = true;
        Assert.IsTrue(_store.All().Single().IsDone);
        Assert.AreEqual("0 left to do", _list.LeftToDo);

        row.DeleteCommand.Execute(null);
        Assert.IsEmpty(_store.All());
        Assert.IsTrue(_list.IsEmpty);
    }

    [TestMethod]
    public void KeepsWhatYouSeeTrueWhenSavingFails()
    {
        Add("Buy rice");
        _store.Broken = true;

        Add("Call home");
        Assert.AreEqual("Call home", _list.NewTitle);
        Assert.AreEqual("The task could not be saved. Try again.", _list.Message);

        var row = _list.Tasks.Single();
        row.IsDone = true;
        Assert.IsFalse(row.IsDone);

        row.DeleteCommand.Execute(null);
        Assert.HasCount(1, _list.Tasks);
    }

    /// <summary>A pretend store that keeps its rows in memory.</summary>
    private sealed class FakeStore : ITaskStore
    {
        private readonly List<TaskItem> _rows = [];
        private long _lastId;

        public bool Broken { get; set; }

        public IReadOnlyList<TaskItem> All() => _rows;

        public TaskItem Add(string title)
        {
            Check();
            var item = new TaskItem(++_lastId, title, false);
            _rows.Add(item);
            return item;
        }

        public void SetDone(long id, bool isDone)
        {
            Check();
            var index = _rows.FindIndex(row => row.Id == id);
            _rows[index] = _rows[index] with { IsDone = isDone };
        }

        public void Delete(long id)
        {
            Check();
            _rows.RemoveAll(row => row.Id == id);
        }

        private void Check()
        {
            if (Broken) throw new SqliteException("The disk is full.", 13);
        }
    }
}

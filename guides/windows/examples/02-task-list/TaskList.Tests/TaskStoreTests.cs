using Microsoft.Data.Sqlite;

namespace TaskList.Tests;

/// <summary>Uses a real database file in a temporary folder.</summary>
[TestClass]
public class TaskStoreTests
{
    private readonly string _folder = Directory.CreateTempSubdirectory("task-list-test-").FullName;

    [TestCleanup]
    public void CleanUp()
    {
        SqliteConnection.ClearAllPools(); // Lets go of the file, so it can be deleted.
        Directory.Delete(_folder, recursive: true);
    }

    [TestMethod]
    public void KeepsTasksInTheFile()
    {
        var path = Path.Combine(_folder, "new", "tasks.db");
        var title = "It's 50% done'); DROP TABLE tasks;--";
        var first = new TaskStore(path);
        var added = first.Add(title);
        first.SetDone(added.Id, true);
        SqliteConnection.ClearAllPools();

        var second = new TaskStore(path);
        Assert.AreEqual(new TaskItem(added.Id, title, true), second.All().Single());

        second.Delete(added.Id);
        Assert.IsEmpty(second.All());
    }
}

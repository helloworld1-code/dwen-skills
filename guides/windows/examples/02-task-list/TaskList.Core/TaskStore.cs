using Microsoft.Data.Sqlite;

namespace TaskList;

/// <summary>One saved task.</summary>
public sealed record TaskItem(long Id, string Title, bool IsDone);

/// <summary>What the list needs from a store. Tests can use a pretend one.</summary>
public interface ITaskStore
{
    IReadOnlyList<TaskItem> All();
    TaskItem Add(string title);
    void SetDone(long id, bool isDone);
    void Delete(long id);
}

/// <summary>Keeps the tasks in a SQLite file.</summary>
public sealed class TaskStore(string path) : ITaskStore
{
    private readonly string _connection = new SqliteConnectionStringBuilder { DataSource = path }.ToString();
    private bool _ready;

    public IReadOnlyList<TaskItem> All()
    {
        using var connection = Open();
        using var command = connection.CreateCommand();
        command.CommandText = "SELECT id, title, done FROM tasks ORDER BY id";
        using var reader = command.ExecuteReader();
        var tasks = new List<TaskItem>();
        while (reader.Read())
            tasks.Add(new TaskItem(reader.GetInt64(0), reader.GetString(1), reader.GetBoolean(2)));
        return tasks;
    }

    // Values go in as parameters ($title), never inside the SQL text, so typed text can never run as a command.
    public TaskItem Add(string title)
    {
        using var connection = Open();
        using var command = connection.CreateCommand();
        command.CommandText = "INSERT INTO tasks (title) VALUES ($title) RETURNING id";
        command.Parameters.AddWithValue("$title", title);
        return new TaskItem((long)command.ExecuteScalar()!, title, false);
    }

    public void SetDone(long id, bool isDone)
    {
        using var connection = Open();
        using var command = connection.CreateCommand();
        command.CommandText = "UPDATE tasks SET done = $done WHERE id = $id";
        command.Parameters.AddWithValue("$done", isDone);
        command.Parameters.AddWithValue("$id", id);
        command.ExecuteNonQuery();
    }

    public void Delete(long id)
    {
        using var connection = Open();
        using var command = connection.CreateCommand();
        command.CommandText = "DELETE FROM tasks WHERE id = $id";
        command.Parameters.AddWithValue("$id", id);
        command.ExecuteNonQuery();
    }

    private SqliteConnection Open()
    {
        if (!_ready) Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(path))!);

        var connection = new SqliteConnection(_connection);
        connection.Open();
        if (_ready) return connection;

        using var command = connection.CreateCommand();
        command.CommandText = """
            CREATE TABLE IF NOT EXISTS tasks (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                title TEXT NOT NULL,
                done INTEGER NOT NULL DEFAULT 0
            )
            """;
        command.ExecuteNonQuery();
        _ready = true;
        return connection;
    }
}

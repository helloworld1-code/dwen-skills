Previous: [WinUI ideas you need](05-winui.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

# ![Save and load data](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/06-data.svg)

Keep settings, records and secrets on the computer, and load data from the internet.

**On this page:** [Where to save it](#where-to-save-it) · [Settings](#settings) · [Files that people choose](#files-that-people-choose) · [Records](#records) · [Secrets](#secrets) · [Load from the internet](#load-from-the-internet) · [Do you need a server?](#do-you-need-a-server)

## Where to save it

| What | Use |
|---|---|
| A small setting, such as a default tip | A small JSON file in the local app data folder |
| Records, such as tasks or notes | [SQLite](04-task-list.md#the-database) |
| Login tokens | Credential Locker |
| Documents that belong to the person | A file in the place they choose |
| Data shared between people | A server |

**Never save next to your `.exe` file.** Normal users often may not write there, and an update replaces it.

**App data is not safe from other apps.** On Windows, most other programs that the same person runs can read it. That is different from a phone.

## Settings

![](../assets/icons/circle-check.svg) An automated test saved and loaded a setting with this code. It works in an installed app and in a plain folder.

```csharp
public record Settings(int DefaultTip = 10);

[JsonSerializable(typeof(Settings))]
public partial class SettingsJson : JsonSerializerContext;

public static class SettingsFile
{
    private static readonly string Folder = Path.Combine(
        Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "MyFirstApp");

    private static readonly string FullName = Path.Combine(Folder, "settings.json");

    public static Settings Load()
    {
        try
        {
            return JsonSerializer.Deserialize(File.ReadAllText(FullName), SettingsJson.Default.Settings) ?? new();
        }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException or JsonException)
        {
            return new(); // No file yet, or a broken one: start with the normal settings.
        }
    }

    public static void Save(Settings settings)
    {
        Directory.CreateDirectory(Folder);
        File.WriteAllText(FullName, JsonSerializer.Serialize(settings, SettingsJson.Default.Settings));
    }
}
```

- Change `MyFirstApp` to the name of your own app.
- `SettingsJson` lets the compiler write the JSON code. Without it, the code can fail in a **trimmed** app, and the release build of Project 1 is trimmed.
- It needs `using System.Text.Json;` and `using System.Text.Json.Serialization;`.

**You will also see `ApplicationData.Current.LocalSettings`.** It is shorter, but it only works in an app that is installed as a package ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/data/store-and-retrieve-app-data)).

## Files that people choose

![](../assets/icons/book-open.svg) Use `FileOpenPicker` and `FileSavePicker` from `Microsoft.Windows.Storage.Pickers`. They open the normal Windows window for choosing a file. Many older examples use `Windows.Storage.Pickers`, which needs extra code to know your window ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/files/using-file-folder-pickers)).

**Treat every file as unknown.** Check its size and its contents before you use it. Someone else may have made it.

## Records

Use **SQLite**. [Project 2](04-task-list.md#the-database) shows a full example, with tests.

- **Give it a full path.** A short name such as `tasks.db` lands in whatever folder the app was started from.
- **Its `Async` methods do not help.** SQLite cannot work in the background by itself, so they run like the normal ones. For a slow question, use [`Task.Run`](05-winui.md#slow-work) ([Microsoft](https://learn.microsoft.com/en-us/dotnet/standard/data/sqlite/async)).
- **Plan for change.** Read [Change the database later](04-task-list.md#change-the-database-later) before you rename or remove a column.

## Secrets

![](../assets/icons/book-open.svg)

- **Best: do not keep passwords at all.** Let people sign in through a service that you trust, and keep only the token it gives you.
- **Keep a token in the Credential Locker**, with the `PasswordVault` class. It holds up to 20 for each app. Know its limit: other normal desktop programs of the same person can read it too ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/security/credential-locker)).

**Never put a private key for a paid service inside your app.** C# apps are easy to open and read. Keep that key on a server, and let the app ask your server.

## Load from the internet

![](../assets/icons/circle-check.svg) This code asked GitHub for public facts about the .NET project in an automated test, and got them.

```csharp
public record Repo(
    [property: JsonPropertyName("name")] string Name,
    [property: JsonPropertyName("stargazers_count")] int Stars);

[JsonSerializable(typeof(Repo))]
public partial class RepoJson : JsonSerializerContext;

public static class GitHub
{
    // One client for the whole app. Making a new one for each request can use up connections.
    private static readonly HttpClient Client = new(
        new SocketsHttpHandler { PooledConnectionLifetime = TimeSpan.FromMinutes(15) })
    {
        Timeout = TimeSpan.FromSeconds(15),
        DefaultRequestHeaders = { { "User-Agent", "my-first-app" } },
    };

    public static async Task<string> DescribeAsync(string url)
    {
        try
        {
            var repo = await Client.GetFromJsonAsync(url, RepoJson.Default.Repo);
            return repo is null ? "The answer was empty." : $"{repo.Name} has {repo.Stars} stars";
        }
        catch (HttpRequestException error) when (error.StatusCode is { } code)
        {
            return $"The server answered {(int)code}.";
        }
        catch (HttpRequestException)
        {
            return "No connection. Try again.";
        }
        catch (TaskCanceledException)
        {
            return "The server took too long. Try again.";
        }
        catch (JsonException)
        {
            return "The answer was not what the app expected.";
        }
    }
}
```

Call it with `await GitHub.DescribeAsync("https://api.github.com/repos/dotnet/runtime")`. It also needs `using System.Net.Http.Json;`.

What to copy from it:

- **Handle each kind of failure:** the server said no, there is no connection, it took too long, or the answer has another shape.
- **Set a timeout.** Without one, people wait 100 seconds.
- **Use `https` only.**

A normal desktop app does not have to ask before it uses the internet. Tell people in your [privacy policy](08-publish.md#before-you-submit) what you send.

## Do you need a server?

Not for notes, timers or calculators. Data on the computer is simpler, faster and more private.

You need one when people share data, sign in on several devices, or when you must keep a key secret. The web guide shows how to build one in [The server and the database](../web/06-server.md), and a Windows app can use the same API.

---

Previous: [WinUI ideas you need](05-winui.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

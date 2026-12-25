using System.Net.Http.Json;
using System.Text.Json;
using System.Text.Json.Serialization;
namespace PageCode;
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

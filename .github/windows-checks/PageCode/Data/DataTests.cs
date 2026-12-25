namespace PageCode;

[TestClass]
[DoNotParallelize]
public class DataTests
{
    private static readonly string FullName = Path.Combine(
        Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "MyFirstApp", "settings.json");

    [TestInitialize]
    public void Refuse()
    {
        // This check writes to the real app data folder, so it only runs on GitHub's computers.
        if (Environment.GetEnvironmentVariable("GITHUB_ACTIONS") != "true") Assert.Inconclusive("Only for GitHub Actions.");
    }

    [TestMethod]
    public void KeepsASetting()
    {
        if (File.Exists(FullName)) File.Delete(FullName);
        Assert.AreEqual(10, SettingsFile.Load().DefaultTip);

        SettingsFile.Save(new Settings(15));
        Assert.AreEqual(15, SettingsFile.Load().DefaultTip);

        File.WriteAllText(FullName, "{ broken");
        Assert.AreEqual(10, SettingsFile.Load().DefaultTip);

        File.WriteAllText(FullName, "{}");
        Assert.AreEqual(10, SettingsFile.Load().DefaultTip);
    }

    [TestMethod]
    public async Task AsksGitHub()
    {
        var answer = await GitHub.DescribeAsync("https://api.github.com/repos/dotnet/runtime");
        Console.WriteLine(answer);
        StringAssert.Matches(answer, new(@"^runtime has \d+ stars$"));
    }

    [TestMethod]
    public async Task ExplainsFailures()
    {
        // A small server on this computer, so a problem at a real server cannot change the result.
        using var server = new System.Net.HttpListener();
        server.Prefixes.Add("http://localhost:5081/");
        server.Start();
        var answers = Task.Run(async () =>
        {
            for (var i = 0; i < 2; i++)
            {
                var context = await server.GetContextAsync();
                context.Response.StatusCode = context.Request.Url!.AbsolutePath == "/missing" ? 404 : 200;
                context.Response.Close("This is not JSON."u8.ToArray(), willBlock: true);
            }
        });

        Assert.AreEqual("The server answered 404.", await GitHub.DescribeAsync("http://localhost:5081/missing"));
        Assert.AreEqual("The answer was not what the app expected.", await GitHub.DescribeAsync("http://localhost:5081/text"));
        await answers;

        Assert.AreEqual("No connection. Try again.", await GitHub.DescribeAsync("https://no-such-server.invalid/"));
    }
}

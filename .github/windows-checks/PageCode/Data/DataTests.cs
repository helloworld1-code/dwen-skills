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
        Assert.AreEqual("The server answered 404.", await GitHub.DescribeAsync("https://github.com/helloworld1-code/no-such-page-here"));
        Assert.AreEqual("No connection. Try again.", await GitHub.DescribeAsync("https://no-such-server.invalid/"));
        Assert.AreEqual("The answer was not what the app expected.", await GitHub.DescribeAsync("https://raw.githubusercontent.com/dotnet/runtime/main/README.md"));
    }
}

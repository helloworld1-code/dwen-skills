using System.Globalization;

namespace TipCalculator.Tests;

[TestClass]
public class TipTests
{
    private static readonly CultureInfo English = CultureInfo.GetCultureInfo("en-US");

    [TestMethod]
    public void AddsTenPercent()
    {
        var tip = new Tip(850m, 10);
        Assert.AreEqual(85m, tip.Amount);
        Assert.AreEqual(935m, tip.Total);
    }

    [TestMethod]
    public void RoundsToTwoDecimals()
    {
        Assert.AreEqual(1.50m, new Tip(9.99m, 15).Amount);
        Assert.AreEqual(0.03m, new Tip(0.25m, 10).Amount);
    }

    [TestMethod]
    public void ReadsDecimalsTheLocalWay()
    {
        Assert.AreEqual(99.5m, Tip.ParseBill(" 99.50 ", English));
        Assert.AreEqual(99.5m, Tip.ParseBill("99,5", CultureInfo.GetCultureInfo("de-DE")));
        Assert.AreEqual(850m, Tip.ParseBill("\u0668\u0665\u0660", English)); // 850 in Arabic digits
    }

    [TestMethod]
    [DataRow("")]
    [DataRow("abc")]
    [DataRow("-5")]
    [DataRow("1.2.3")]
    [DataRow("1,000")]
    [DataRow("1.234")]
    [DataRow(".5")]
    [DataRow("1234567890")]
    public void RejectsBadInput(string text) => Assert.IsNull(Tip.ParseBill(text, English));
}

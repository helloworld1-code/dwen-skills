using System.Globalization;

namespace TipCalculator;

/// <summary>The rules of the calculator. There is no window code here, so it is easy to test.</summary>
public readonly record struct Tip(decimal Bill, int Percent)
{
    public decimal Amount => Math.Round(Bill * Percent / 100, 2, MidpointRounding.AwayFromZero);

    public decimal Total => Bill + Amount;

    /// <summary>Turns typed text into an amount of money. Returns null if it is not one.</summary>
    public static decimal? ParseBill(string text, CultureInfo? culture = null)
    {
        var separator = (culture ?? CultureInfo.CurrentCulture).NumberFormat.NumberDecimalSeparator;
        var parts = text.Trim().Split(separator);
        if (parts.Length > 2) return null;

        var whole = parts[0];
        var decimals = parts.Length == 2 ? parts[1] : "";
        if (whole.Length is 0 or > 9 || decimals.Length > 2) return null;

        var number = 0m;
        foreach (var character in whole + decimals)
        {
            // This also reads the digits of other scripts, such as Arabic.
            var digit = CharUnicodeInfo.GetDecimalDigitValue(character);
            if (digit < 0) return null;
            number = number * 10 + digit;
        }

        return decimals.Length switch { 0 => number, 1 => number / 10, _ => number / 100 };
    }
}

import Foundation

/// The rules of the calculator. There is no screen code here, so it is easy to test.
struct Tip {
    var bill: Decimal
    var percent: Int

    var amount: Decimal {
        var exact = bill * Decimal(percent) / 100
        var rounded = Decimal()
        NSDecimalRound(&rounded, &exact, 2, .plain)
        return rounded
    }

    var total: Decimal { bill + amount }

    /// Turns typed text into an amount of money. Returns nil if it is not one.
    static func parseBill(_ text: String, locale: Locale = .current) -> Decimal? {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        let separator = locale.decimalSeparator ?? "."
        let parts = trimmed.components(separatedBy: separator)

        guard parts.count <= 2, let whole = parts.first, !whole.isEmpty else { return nil }
        let decimals = parts.count == 2 ? parts[1] : ""
        guard whole.count <= 9, decimals.count <= 2 else { return nil }

        // wholeNumberValue also reads the digits of other scripts, such as Arabic.
        let digits = (whole + decimals).map(\.wholeNumberValue)
        guard digits.allSatisfy({ (0...9).contains($0 ?? -1) }) else { return nil }

        let number = digits.reduce(Decimal(0)) { $0 * 10 + Decimal($1 ?? 0) }
        return decimals.isEmpty ? number : number / (decimals.count == 1 ? 10 : 100)
    }
}

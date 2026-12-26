import Foundation
import Testing
@testable import TipCalculator

private let english = Locale(identifier: "en_US")
private let german = Locale(identifier: "de_DE")
private let egyptian = Locale(identifier: "ar_EG")

private func money(_ text: String) -> Decimal { Decimal(string: text)! }

@MainActor
struct TipTests {
    @Test func addsTenPercent() {
        let tip = Tip(bill: 850, percent: 10)
        #expect(tip.amount == 85)
        #expect(tip.total == 935)
    }

    @Test func roundsToTwoDecimals() {
        #expect(Tip(bill: money("10.05"), percent: 15).amount == money("1.51"))
    }

    @Test func readsDecimalsTheLocalWay() {
        #expect(Tip.parseBill("99.50", locale: english) == money("99.5"))
        #expect(Tip.parseBill("99,50", locale: german) == money("99.5"))
        #expect(Tip.parseBill("٩٩٫٥٠", locale: egyptian) == money("99.5"))
        #expect(Tip.parseBill("1.5", locale: english) == money("1.5"))
    }

    @Test(arguments: ["", "abc", "-5", "1.2.3", "1.234", ".", "12abc", "1234567890"])
    func rejectsBadInput(_ text: String) {
        #expect(Tip.parseBill(text, locale: english) == nil)
    }
}

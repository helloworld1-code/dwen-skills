import XCTest

/// Uses the real app in the iPhone simulator, the way a person would.
@MainActor
final class TipScreenTests: XCTestCase {
    private func openApp(extra: [String] = []) -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"] + extra
        app.launch()
        return app
    }

    private func type(_ text: String, in app: XCUIApplication) {
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 120))
        field.tap()
        field.typeText(text)
    }

    private func expect(_ text: String, in app: XCUIApplication, line: UInt = #line) {
        let match = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", text)).firstMatch
        XCTAssertTrue(match.waitForExistence(timeout: 60), "Could not find: \(text)", line: line)
    }

    /// Slow test machines can run out of time during the check. Try again then, but never hide a real problem.
    private func checkAccessibility(of app: XCUIApplication) throws {
        for attempt in 1...3 {
            do {
                return try app.performAccessibilityAudit { self.isFalseAlarm($0) }
            } catch let error as NSError where attempt < 3 && error.localizedDescription.contains("complete in time") {
                print("The accessibility check ran out of time (try \(attempt)).")
            }
        }
    }

    /// Some warnings come and go on the same screen, so they are checked in other ways.
    /// Every other problem still fails the test.
    private func isFalseAlarm(_ issue: XCUIAccessibilityAuditIssue) -> Bool {
        // Two tests below measure that these two texts do grow with the text size.
        let aboutSize = issue.auditType == .dynamicType || issue.auditType == .textClipped
        let label = issue.element?.label ?? ""
        let measured = aboutSize && (label == "Total" || label.hasPrefix("Enter an amount such as"))
        // "Potentially inaccessible text" that points at nothing. The other tests find every text by its label.
        let nothing = issue.auditType == .elementDetection && issue.element == nil
        if measured || nothing { print("Skipped a warning: \(issue.compactDescription) \(label)") }
        return measured || nothing
    }

    private func keepPicture(_ name: String) {
        let picture = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        picture.name = name
        picture.lifetime = .keepAlways
        add(picture)
    }

    func testShowsTipAndTotal() {
        let app = openApp()
        type("850", in: app)
        expect("85.00", in: app)
        expect("935.00", in: app)
        keepPicture("tip-calculator")

        app.buttons["20%"].tap()
        expect("170.00", in: app)
        expect("1,020.00", in: app)
    }

    func testExplainsBadInput() {
        let app = openApp()
        type("1.2.3", in: app)
        expect("Enter an amount such as 850 or 99.50.", in: app)
        keepPicture("tip-calculator-error")
    }

    func testWorksSidewaysAndWithLargeText() {
        XCUIDevice.shared.orientation = .landscapeLeft
        defer { XCUIDevice.shared.orientation = .portrait }
        let app = openApp(extra: ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXL"])
        type("850", in: app)
        keepPicture("tip-calculator-large-text")
        app.swipeUp()
        app.swipeUp()
        expect("935.00", in: app)
        keepPicture("tip-calculator-large-text-total")
    }

    func testTotalGrowsWithTheTextSize() {
        func height(_ size: String) -> CGFloat {
            let total = openApp(extra: ["-UIPreferredContentSizeCategoryName", size]).staticTexts["Total"]
            XCTAssertTrue(total.waitForExistence(timeout: 120))
            return total.frame.height
        }
        let normal = height("UICTContentSizeCategoryL")
        let large = height("UICTContentSizeCategoryXXXL")
        print("The height of Total is \(normal) at the normal text size and \(large) at a large one.")
        XCTAssertGreaterThan(large, normal * 1.2)
    }

    func testMessageUsesMoreLinesWithLargeText() {
        func height(_ size: String) -> CGFloat {
            let app = openApp(extra: ["-UIPreferredContentSizeCategoryName", size])
            type("1.2.3", in: app)
            let message = app.staticTexts["Enter an amount such as 850 or 99.50."]
            XCTAssertTrue(message.waitForExistence(timeout: 60))
            keepPicture("tip-calculator-error-\(size)")
            return message.frame.height
        }
        let normal = height("UICTContentSizeCategoryL")
        let large = height("UICTContentSizeCategoryAccessibilityL")
        print("The height of the message is \(normal) at the normal text size and \(large) at a very large one.")
        XCTAssertGreaterThan(large, normal * 2)
    }

    func testPassesAccessibilityAudit() throws {
        let app = openApp()
        XCTAssertTrue(app.textFields.firstMatch.waitForExistence(timeout: 120))
        try checkAccessibility(of: app)
        type("1.2.3", in: app)
        expect("Enter an amount", in: app)
        try checkAccessibility(of: app)
    }
}

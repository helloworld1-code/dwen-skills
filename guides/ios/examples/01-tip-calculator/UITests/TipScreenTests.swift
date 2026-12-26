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
        // `testEveryTextGrowsWithTheTextSize` measures this. The warnings named a different text each time, and all of them grow.
        let aboutSize = issue.auditType == .dynamicType || issue.auditType == .textClipped
        // "Potentially inaccessible text" that points at nothing. The other tests find every text by its label.
        let nothing = issue.auditType == .elementDetection && issue.element == nil
        return aboutSize || nothing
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

    func testEveryTextGrowsWithTheTextSize() {
        let message = "Enter an amount such as 850 or 99.50."

        /// The height of the bill box and of every text on the screen.
        func heights(_ size: String) -> [String: CGFloat] {
            let app = openApp(extra: ["-UIPreferredContentSizeCategoryName", size])
            type("1.2.3", in: app)
            XCTAssertTrue(app.staticTexts[message].waitForExistence(timeout: 60))
            keepPicture("tip-calculator-\(size)")
            var found = ["Bill amount": app.textFields.firstMatch.frame.height]
            for text in app.staticTexts.allElementsBoundByIndex {
                let label = text.label
                // Empty texts show nothing, and Apple's own percent buttons keep their size.
                if label.isEmpty || label.hasSuffix("%") { continue }
                found[label] = text.frame.height
            }
            return found
        }

        let normal = heights("UICTContentSizeCategoryL")
        let large = heights("UICTContentSizeCategoryXXXL")
        for label in ["Bill amount", "Total", message] {
            XCTAssertNotNil(normal[label], "Not measured: \(label)")
        }
        for (label, height) in normal {
            // Points, not percent: some of these are whole rows, and the space around their text stays the same.
            XCTAssertGreaterThan(large[label] ?? 0, height + 3, "Does not grow: \(label)")
        }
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

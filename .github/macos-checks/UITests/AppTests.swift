import XCTest

/// Uses the two finished Mac apps, the way a person would.
@MainActor
final class AppTests: XCTestCase {
    private static let examples = URL(filePath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent() // macos-checks
        .deletingLastPathComponent().deletingLastPathComponent() // the repository
        .appending(path: "guides/macos/examples")

    private func open(_ path: String, home: URL? = nil) -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication(url: Self.examples.appending(path: path))
        app.launchArguments = ["-AppleLanguages", "(en)", "-AppleLocale", "en_US", "-ApplePersistenceIgnoreState", "YES"]
        app.launchEnvironment["CFFIXED_USER_HOME"] = home?.path()
        app.launch()
        XCTAssertTrue(app.windows.firstMatch.waitForExistence(timeout: 60))
        return app
    }

    private func openTip() -> XCUIApplication { open("01-tip-calculator/build/TipCalculator.app") }
    private func openTasks(home: URL) -> XCUIApplication { open("02-task-list/build/TaskList.app", home: home) }

    private func expect(_ text: String, in app: XCUIApplication, line: UInt = #line) {
        // Only text: a check box has a number as its value, and CONTAINS stops the test on a number.
        let found = NSPredicate(format: "label CONTAINS %@ OR value CONTAINS %@", text, text)
        let match = app.windows.firstMatch.staticTexts.matching(found).firstMatch
        if !match.waitForExistence(timeout: 60) {
            XCTFail("Could not find: \(text)\n\(app.debugDescription)", line: line)
        }
    }

    /// Fails on every accessibility problem except two, which it prints for a person to read:
    /// "Parent/Child mismatch", and a group without a name. SwiftUI makes both itself, around the whole screen.
    private func audit(_ app: XCUIApplication) throws {
        try app.performAccessibilityAudit { issue in
            print("AUDIT", issue.auditType.rawValue, issue.compactDescription, "|", issue.detailedDescription, "|",
                  issue.element?.debugDescription.split(separator: "\n").prefix(4).joined(separator: " / ") ?? "no element")
            let namelessGroup = issue.auditType == .sufficientElementDescription && issue.element?.elementType == .group
            return issue.auditType == .parentChild || namelessGroup
        }
    }

    private func keepPicture(of app: XCUIApplication, _ name: String) {
        let picture = XCTAttachment(screenshot: app.windows.firstMatch.screenshot())
        picture.name = name
        picture.lifetime = .keepAlways
        add(picture)
    }

    func testTipCalculator() throws {
        let app = openTip()
        let bill = app.textFields.firstMatch
        bill.click()
        bill.typeText("1.2.3")
        expect("Enter an amount such as 850 or 99.50.", in: app)
        keepPicture(of: app, "macos-tip-calculator-error")

        bill.typeKey("a", modifierFlags: .command)
        bill.typeText("850")
        expect("935.00", in: app)
        keepPicture(of: app, "macos-tip-calculator")

        app.radioButtons["20%"].click()
        expect("1,020.00", in: app)
        app.typeKey("c", modifierFlags: [.command, .shift])
        XCTAssertEqual(NSPasteboard.general.string(forType: .string), "1,020.00")

        // A Window scene quits the app when its only window closes.
        app.typeKey("w", modifierFlags: .command)
        XCTAssertTrue(app.wait(for: .notRunning, timeout: 30))
    }

    func testTaskList() throws {
        // A place that belongs to no app. In the test's own folder, macOS would ask for permission first.
        let home = URL(filePath: "/private/tmp/task-list-\(UUID())")

        var app = openTasks(home: home)
        expect("No tasks yet", in: app)
        app.buttons["Add task"].click()
        expect("Write a task first.", in: app)

        // The box has the keyboard from the start, so there is no click before typing.
        app.typeText("Buy rice\r")
        XCTAssertTrue(app.checkBoxes["Buy rice"].waitForExistence(timeout: 30))
        app.typeText("Call home about the weekend\r")
        XCTAssertTrue(app.checkBoxes["Call home about the weekend"].waitForExistence(timeout: 30))
        app.checkBoxes["Buy rice"].click()
        expect("1 left to do", in: app)
        keepPicture(of: app, "macos-task-list")

        app.terminate()
        app = openTasks(home: home)
        XCTAssertTrue(app.checkBoxes["Buy rice"].waitForExistence(timeout: 30))
        XCTAssertEqual(app.checkBoxes["Buy rice"].value as? Int, 1)
        expect("1 left to do", in: app)

        // Choose a row, then press Delete.
        app.outlines.firstMatch.outlineRows.element(boundBy: 1).coordinate(withNormalizedOffset: CGVector(dx: 0.8, dy: 0.5)).click()
        app.typeKey(.delete, modifierFlags: [])
        XCTAssertTrue(app.checkBoxes["Call home about the weekend"].waitForNonExistence(timeout: 30))
        app.buttons["Delete Buy rice"].click()
        expect("No tasks yet", in: app)
    }

    func testTipCalculatorAccessibility() throws {
        let app = openTip()
        app.textFields.firstMatch.click()
        app.textFields.firstMatch.typeText("1.2.3")
        expect("Enter an amount such as 850 or 99.50.", in: app)
        try audit(app)
    }

    func testTaskListAccessibility() throws {
        let app = openTasks(home: URL(filePath: "/private/tmp/task-list-\(UUID())"))
        app.typeText("Buy rice\r")
        XCTAssertTrue(app.checkBoxes["Buy rice"].waitForExistence(timeout: 60))
        try audit(app)
    }
}

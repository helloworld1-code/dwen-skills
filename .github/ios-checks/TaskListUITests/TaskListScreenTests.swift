import XCTest

/// Uses the installed Expo app in the iPhone simulator, the way a person would.
@MainActor
final class TaskListScreenTests: XCTestCase {
    private let app = XCUIApplication(bundleIdentifier: "com.example.tasklist")

    private func element(_ label: String) -> XCUIElement {
        app.descendants(matching: .any).matching(NSPredicate(format: "label == %@", label)).firstMatch
    }

    private func expect(_ label: String, line: UInt = #line) {
        XCTAssertTrue(element(label).waitForExistence(timeout: 180), "Could not find: \(label)", line: line)
    }

    private func addTask(_ title: String) {
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 180))
        field.tap()
        field.typeText(title + "\n")
        expect(title)
        // An empty box gives its hint as its value.
        let empty = expectation(for: NSPredicate(format: "value == %@ OR value == %@", "New task", ""), evaluatedWith: field)
        wait(for: [empty], timeout: 60)
    }

    /// Slow test machines can run out of time during the check. Try again then, but never hide a real problem.
    private func checkAccessibility(of app: XCUIApplication) throws {
        for attempt in 1...3 {
            do {
                return try app.performAccessibilityAudit()
            } catch let error as NSError where attempt < 3 && error.localizedDescription.contains("complete in time") {
                print("The accessibility check ran out of time (try \(attempt)).")
            }
        }
    }

    private func keepPicture(_ name: String) {
        let picture = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        picture.name = name
        picture.lifetime = .keepAlways
        add(picture)
    }

    func testAddTickReopenAndDelete() {
        continueAfterFailure = false
        app.launch()
        expect("No tasks yet.")

        element("Add task").tap()
        expect("Write a task first.")

        addTask("Buy rice")
        addTask("Call home")
        expect("2 left to do")

        element("Buy rice").tap()
        expect("1 left to do")
        keepPicture("task-list")

        // The tasks must still be there after the app is closed.
        app.terminate()
        app.launch()
        expect("Buy rice")
        expect("Call home")
        expect("1 left to do")

        element("Delete Buy rice").tap()
        element("Delete Call home").tap()
        expect("No tasks yet.")
        expect("0 left to do")
    }

    func testKeepsEveryLetterOfFastTyping() {
        continueAfterFailure = false
        app.launch()
        for title in ["Call home about the train tickets", "Buy rice, eggs, milk and bread for the week"] {
            addTask(title)
            element("Delete \(title)").tap()
            expect("No tasks yet.")
        }
    }

    func testPassesAccessibilityAudit() throws {
        app.launch()
        expect("Task list")
        try checkAccessibility(of: app)
    }
}

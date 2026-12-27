Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

# ![Swift basics](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/02-swift.svg)

The parts of Swift you need before your first app.

**On this page:** [Try it](#try-it) · [What each part means](#what-each-part-means) · [The words you will meet](#the-words-you-will-meet) · [Where to learn more](#where-to-learn-more)

## Try it

**Swift** is Apple's programming language. **SwiftUI** is the toolkit you use, in Swift, to build windows. Learn a little Swift first.

Save this as `basics.swift`: ![](../assets/icons/circle-check.svg)

```swift
import Foundation

// 1. let never changes. var can change.
let trip = "Baguio"
var days = 2
days += 1
print("\(trip) for \(days) days")

// 2. A struct groups values that belong together.
struct Expense {
    let name: String
    let cost: Decimal
    var isPaid = false
}

var expenses = [
    Expense(name: "Bus", cost: 760),
    Expense(name: "Room", cost: 2400),
    Expense(name: "Food", cost: 1250.50),
]
expenses[0].isPaid = true

// 3. A function takes values in and gives one back.
func total(of expenses: [Expense]) -> Decimal {
    expenses.reduce(0) { $0 + $1.cost }
}
print("Total:", total(of: expenses))
print("Not paid:", expenses.filter { !$0.isPaid }.map { $0.name })

// 4. An optional is a value that might be missing. Unwrap it before you use it.
if let food = expenses.first(where: { $0.name == "Food" }) {
    print("Food costs", food.cost)
}
let people = Int("three") ?? 1
print("People:", people)

// 5. An enum lists every possible case, and switch must handle them all.
enum Budget {
    case enough(left: Decimal)
    case tooSmall
}

func check(_ money: Decimal) -> Budget {
    let left = money - total(of: expenses)
    return left >= 0 ? .enough(left: left) : .tooSmall
}

switch check(5000) {
case .enough(let left): print("Enough, with \(left) left")
case .tooSmall: print("Too small")
}

// 6. Some work can fail. Mark it with throws, call it with try, and catch the problem.
enum ExpenseError: Error { case noName }

func add(_ name: String, _ cost: Decimal) throws {
    guard !name.isEmpty else { throw ExpenseError.noName }
    expenses.append(Expense(name: name, cost: cost))
}

do {
    try add("", 100)
} catch {
    print("Not added: \(error)")
}
```

Open Terminal in the same folder and run it:

```bash
swift basics.swift
```

You should see:

```text
Baguio for 3 days
Total: 4410.5
Not paid: ["Room", "Food"]
Food costs 1250.5
People: 1
Enough, with 589.5 left
Not added: noName
```

**Practice:** change `5000` to `4000`, and change `"three"` to `"3"`. Guess the output before you run it again.

## What each part means

| Idea | In the example | Remember |
|---|---|---|
| Constant and variable | `let trip`, `var days` | Use `let` until you need to change the value |
| Text with values inside | `"\(trip)"` | `\( )` puts a value into text |
| Struct | `struct Expense` | Your own type. Copying a struct gives you a separate copy |
| `Decimal` | `cost: Decimal` | Use it for money. `Double` cannot hold every cent exactly |
| Function | `total(of:)` | You write the label when you call it: `total(of: expenses)` |
| Closure | `{ !$0.isPaid }` | A small function without a name. `$0` is the first value it gets |
| Optional | `Int("three")` | It may be empty (`nil`). Swift makes you check before you use it |
| Default value | `?? 1` | The value to use when the optional is empty |
| Enum and switch | `Budget` | Lists every case, so you cannot forget one |
| Errors | `throws`, `try`, `catch` | You always see which line can fail |

**Avoid `!` after an optional**, as in `Int("three")!`. It means "I promise this is not empty", and the app crashes when the promise is wrong.

## The words you will meet

- **Class:** like a struct, but every part of the app that holds it shares the same one. You will use it for data that the window shows.
- **Protocol:** a list of things that a type promises to have. `View` is a protocol, and every piece of a SwiftUI window follows it.
- **Extension:** adds something to a type that already exists.
- **`async` and `await`:** mark work that takes time, such as loading from the internet, so the window does not freeze.
- **`@MainActor`:** says that code runs on the **main actor**, the one place that may change the window. Swift checks this for you while it builds.
- **Package:** a folder with a `Package.swift` file, which says what to build. Both projects here are packages.
- **Module:** a named box of code, such as `SwiftUI` or `Foundation`. You open it with `import`.

You do not need to master these today.

## Where to learn more

- [A Swift Tour](https://docs.swift.org/latest/documentation/the-swift-programming-language/guidedtour/): the official short tour of the language.
- [The Swift Programming Language](https://docs.swift.org/latest/documentation/the-swift-programming-language/): the full official book, free.
- [Develop in Swift Tutorials](https://developer.apple.com/tutorials/develop-in-swift/): Apple's lessons for beginners, using Xcode. The examples are mainly iPhone apps, but the Swift is the same.

---

Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

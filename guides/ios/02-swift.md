Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

# ![Swift basics](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/02-swift.svg)

The parts of Swift you need before your first app. You can run all of it without Xcode.

**On this page:** [Try it](#try-it) · [What each part means](#what-each-part-means) · [The words you will meet](#the-words-you-will-meet) · [Where to learn more](#where-to-learn-more)

## Try it

**Swift** is Apple's programming language. **SwiftUI** is the toolkit you use, in Swift, to build screens. Learn a little Swift first.

Save this as `basics.swift`: ![](../assets/icons/circle-check.svg)

```swift
// 1. let never changes. var can change.
let shop = "Corner Cafe"
var visits = 0
visits += 1
print("\(shop): visit \(visits)")

// 2. A struct groups values that belong together.
struct Task {
    let title: String
    var isDone = false
}

var tasks = [Task(title: "Buy rice"), Task(title: "Call home")]
tasks[0].isDone = true

// 3. A function takes values in and gives one back.
func openTitles(in tasks: [Task]) -> [String] {
    tasks.filter { !$0.isDone }.map { $0.title }
}
print("Open:", openTitles(in: tasks))

// 4. An optional is a value that might be missing. Unwrap it before you use it.
let typed = "12"
if let number = Int(typed) {
    print("Number:", number)
} else {
    print("Not a number")
}

// 5. An enum lists every possible case, and switch must handle them all.
enum Screen {
    case loading
    case ready([Task])
    case failed(String)
}

let screen = Screen.ready(tasks)
switch screen {
case .loading: print("Loading")
case .ready(let tasks): print("Showing \(tasks.count) tasks")
case .failed(let reason): print("Error: \(reason)")
}
```

Open a terminal in the same folder and run it:

```bash
swift basics.swift
```

You should see:

```text
Corner Cafe: visit 1
Open: ["Call home"]
Number: 12
Showing 2 tasks
```

**Practice:** change `"12"` to `"twelve"` and run it again. Then add a third task and mark it done. Guess the output before you look.

## What each part means

| Idea | In the example | Remember |
|---|---|---|
| Constant and variable | `let shop`, `var visits` | Use `let` until you need to change the value |
| Text with values inside | `"\(shop)"` | `\( )` puts a value into text |
| Struct | `struct Task` | Your own type. Copying a struct gives you a separate copy |
| Function | `openTitles(in:)` | You write the label when you call it: `openTitles(in: tasks)` |
| Closure | `{ !$0.isDone }` | A small function without a name. `$0` is the first value it gets |
| Optional | `Int(typed)` | It may be empty (`nil`). Swift makes you check before you use it |
| Enum and switch | `Screen` | Lists every case, so you cannot forget one |

**Avoid `!` after an optional**, as in `Int(typed)!`. It means "I promise this is not empty", and the app crashes when the promise is wrong. Use `if let`, `guard let`, or a default value such as `Int(typed) ?? 0`.

## The words you will meet

- **Class:** like a struct, but every part of the app that holds it shares the same one. You will use it for data shared between screens.
- **Protocol:** a list of things a type promises to have. `View` is a protocol, and every SwiftUI screen follows it.
- **`async` and `await`:** mark work that takes time, such as loading from the internet, so the screen does not freeze. See [Save and load data](06-data.md).
- **`throws` and `try`:** mark work that can fail. You handle the failure with `do` and `catch`.
- **Actor and `@MainActor`:** rules that stop two pieces of code from changing the same data at once. Screen code runs on the **main actor**. New app projects made with Xcode 26 put your code there by default ([Apple](https://developer.apple.com/videos/play/wwdc2025/268/)).

You do not need to master these today.

## Where to learn more

- [A Swift Tour](https://docs.swift.org/latest/documentation/the-swift-programming-language/guidedtour/): the official short tour of the language.
- [The Swift Programming Language](https://docs.swift.org/latest/documentation/the-swift-programming-language/): the full official book, free.
- [Develop in Swift Tutorials](https://developer.apple.com/tutorials/develop-in-swift/): Apple's lessons for beginners, using Xcode.

---

Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

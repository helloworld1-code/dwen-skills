Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

# ![SwiftUI ideas you need](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/05-swiftui.svg)

How windows, menus, sidebars and state work in a Mac app.

**On this page:** [Views and state](#views-and-state) · [Windows](#windows) · [Menus](#menus) · [A settings window](#a-settings-window) · [A sidebar](#a-sidebar) · [Tables](#tables) · [Open a file](#open-a-file) · [Slow work](#slow-work) · [The menu bar](#the-menu-bar) · [When you need AppKit](#when-you-need-appkit) · [Newer macOS](#newer-macos) · [Old code you will find](#old-code-you-will-find)

![](../assets/icons/circle-check.svg) The Swift compiler accepted every example on this page on macOS 15, except the last one, which needs a newer SDK. They are pieces of code to put into a project, not full apps.

## Views and state

A **view** is one piece of a window. Small views join to make bigger ones. You describe how it should look for the current data, and SwiftUI does the drawing.

```swift
struct Counter: View {
    @State private var count = 0

    var body: some View {
        HStack {
            Text("Cups of tea: \(count)")
            Button("Add one") { count += 1 }
        }
        .padding()
    }
}
```

| You need | Use |
|---|---|
| A value for one view | `@State` |
| To change a value that a parent owns | `@Binding` |
| Data shared by several views | A class with `@Observable`, kept in `@State` by its owner |
| A `$` link to a shared object you were given | `@Bindable` |
| Something from the system, such as dark mode | `@Environment` |
| A small setting that is saved | `@AppStorage` |

Keep one owner for each value. Two copies of the same value will disagree sooner or later.

The words after a view, such as `.padding()`, are **modifiers**. Their order matters: padding and then a background is not the same as a background and then padding.

## Windows

A **scene** is a window, or a group of windows. An app can have several.

| Scene | Use it for | From macOS |
|---|---|---|
| `WindowGroup` | The usual start. People can open more of the same window. The app stays open when all are closed | 11 |
| `Window` | One window only. When it is the main scene, closing it quits the app | 13 |
| `DocumentGroup` | Apps that open and save files, such as a text editor | 11 |
| `Settings` | The settings window | 11 |
| `MenuBarExtra` | A small menu at the top right of the screen | 13 |

This app has a main window, and a second one that opens from a button:

```swift
struct NotesApp: App {
    var body: some Scene {
        WindowGroup {
            HelpButton()
        }
        .defaultSize(width: 600, height: 400)

        Window("Help", id: "help") {
            Text("Press Command + N for a new note.")
                .padding()
        }
    }
}

struct HelpButton: View {
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Button("Show help") { openWindow(id: "help") }
    }
}
```

In a real app, write `@main` above the `App`. If the help window is already open, it comes to the front.

**Let people resize.** Set a smallest size with `.frame(minWidth: 300, minHeight: 300)`, and check the window when it is tiny and when it fills the screen.

## Menus

Mac users look in the menu bar first. You get the usual menus for free, such as Copy and Paste. Add your own commands to them:

```swift
struct TimerApp: App {
    @State private var minutes = 5

    var body: some Scene {
        Window("Timer", id: "main") {
            Text("\(minutes) minutes")
                .padding(40)
        }
        .commands {
            CommandMenu("Timer") {
                Button("One minute more") { minutes += 1 }
                    .keyboardShortcut("+")
                Button("Start again") { minutes = 5 }
                    .keyboardShortcut("r", modifiers: [.command, .shift])
            }
        }
    }
}
```

- `.keyboardShortcut("+")` means **Command +**. You do not write the Command key.
- Do not take shortcuts that people already know, such as **Command + C** or **Command + Q**.
- Apple's advice is that every command of your app can be found in the menu bar ([Apple](https://developer.apple.com/design/human-interface-guidelines/designing-for-macos)).

## A settings window

Add a `Settings` scene, and macOS makes the menu item **Settings** and its shortcut, **Command + comma**.

```swift
struct SettingsView: View {
    @AppStorage("defaultTip") private var defaultTip = 10
    @AppStorage("roundUp") private var roundUp = false

    var body: some View {
        Form {
            Stepper("Default tip: \(defaultTip)%", value: $defaultTip, in: 0...30, step: 5)
            Toggle("Round the total up", isOn: $roundUp)
        }
        .formStyle(.grouped)
        .frame(width: 360)
    }
}

struct ShopApp: App {
    var body: some Scene {
        WindowGroup { SettingsLink() }
        Settings { SettingsView() }
    }
}
```

Settings on a Mac work at once. There is no Save button.

## A sidebar

Most larger Mac apps have a list on the left and the content on the right.

```swift
struct Recipe: Identifiable, Hashable {
    let id: Int
    let name: String
    let minutes: Int
}

struct RecipeBook: View {
    let recipes: [Recipe]
    @State private var chosen: Recipe.ID?

    var body: some View {
        NavigationSplitView {
            List(recipes, selection: $chosen) { recipe in
                Text(recipe.name)
            }
            .navigationTitle("Recipes")
        } detail: {
            if let recipe = recipes.first(where: { $0.id == chosen }) {
                Text("\(recipe.name) takes \(recipe.minutes) minutes")
            } else {
                Text("Choose a recipe")
            }
        }
    }
}
```

`Identifiable` gives each row its own ID, so SwiftUI knows which row changed. Always show something when nothing is chosen.

## Tables

A Mac has room for columns. People can click a heading to sort.

```swift
struct RecipeTable: View {
    @State var recipes: [Recipe]
    @State private var order = [KeyPathComparator(\Recipe.name)]
    @State private var chosen: Set<Recipe.ID> = []

    var body: some View {
        Table(recipes, selection: $chosen, sortOrder: $order) {
            TableColumn("Name", value: \.name)
            TableColumn("Minutes", value: \.minutes) { recipe in
                Text(recipe.minutes, format: .number)
            }
        }
        .onChange(of: order) { recipes.sort(using: order) }
        .contextMenu(forSelectionType: Recipe.ID.self) { ids in
            Button("Delete") { recipes.removeAll { ids.contains($0.id) } }
        }
    }
}
```

A `Set` as the selection lets people choose several rows with **Shift** or **Command**. The **context menu** opens with a right-click, or Control-click. Offer the same action somewhere else too, because not everyone tries that.

## Open a file

```swift
struct FileReader: View {
    @State private var isChoosing = false
    @State private var text = "No file yet"

    var body: some View {
        VStack {
            Text(text)
            Button("Open a text file") { isChoosing = true }
        }
        .padding()
        .fileImporter(isPresented: $isChoosing, allowedContentTypes: [.plainText]) { result in
            do {
                let file = try result.get()
                let hasAccess = file.startAccessingSecurityScopedResource()
                defer { if hasAccess { file.stopAccessingSecurityScopedResource() } }
                text = try String(contentsOf: file, encoding: .utf8)
            } catch {
                text = "The file could not be opened."
            }
        }
    }
}
```

The two long lines ask macOS for permission to read the file. You need them when your app runs in the [sandbox](06-data.md#the-sandbox), and they do no harm without it.

## Slow work

The window freezes while the main actor is busy. After a few seconds, people see the spinning colour wheel. Move slow work away, and come back with the answer:

```swift
func countWords(in file: URL) async throws -> Int {
    try await Task.detached {
        try String(contentsOf: file, encoding: .utf8).split(whereSeparator: \.isWhitespace).count
    }.value
}

struct WordCount: View {
    let file: URL
    @State private var result = "Counting…"

    var body: some View {
        Text(result)
            .task {
                do {
                    result = "\(try await countWords(in: file)) words"
                } catch {
                    result = "The file could not be read."
                }
            }
    }
}
```

- `.task` starts when the view appears, and is cancelled when the view goes away.
- `Task.detached` runs away from the main actor, so the window stays usable. It is **not** cancelled with the view: it runs to its end. That is fine for short work like this.
- Loading from the internet with `await` does not need this. It already waits without freezing the window.

New Xcode app projects put your code on the main actor by default. A package, as in this guide, does not. That is why the examples write `@MainActor` where it matters ([Apple](https://developer.apple.com/videos/play/wwdc2025/268/)).

## The menu bar

A small tool can live at the top of the screen:

```swift
struct CupsApp: App {
    @State private var cups = 0

    var body: some Scene {
        MenuBarExtra("Cups", systemImage: "cup.and.saucer") {
            Text("\(cups) cups today")
            Button("Add a cup") { cups += 1 }
            Divider()
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }
}
```

To hide the app from the Dock, set `LSUIElement` to true in `Info.plist` ([Apple](https://developer.apple.com/documentation/swiftui/menubarextra)). Without Xcode, add `<key>LSUIElement</key><true/>` to the list in [`make-app.sh`](examples/make-app.sh). Also remove the line `setActivationPolicy(.regular)`, because it brings the Dock icon back. Then add a Quit button, because there is no other place to quit.

## When you need AppKit

**AppKit** is the older Mac toolkit. SwiftUI does not cover everything, and you can mix them. This wraps an AppKit control, so that SwiftUI can show it:

```swift
struct StarRating: NSViewRepresentable {
    let stars: Double

    func makeNSView(context: Context) -> NSLevelIndicator {
        let view = NSLevelIndicator()
        view.levelIndicatorStyle = .rating
        view.maxValue = 5
        view.isEditable = false
        return view
    }

    func updateNSView(_ view: NSLevelIndicator, context: Context) {
        view.doubleValue = stars
    }
}
```

`makeNSView` runs once. `updateNSView` runs each time the value changes. Names that start with `NS` belong to AppKit or to older parts of Apple's systems.

## Newer macOS

Your app has an oldest macOS that it supports. To use something newer, check first. ![](../assets/icons/circle-check.svg) The compiler accepted this piece with Xcode 27.3. Nobody has seen it on a screen yet:

```swift
struct NewLabel: View {
    var body: some View {
        if #available(macOS 26, *) {
            Text("New").padding().glassEffect()
        } else {
            Text("New").padding().background(.regularMaterial, in: .capsule)
        }
    }
}
```

**Liquid Glass** is the see-through look that Apple added in macOS 26 ([Apple](https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass)):

- Standard bars, sidebars, sheets and buttons get it by themselves when you build with a recent Xcode.
- Remove your own backgrounds behind toolbars and sidebars.
- Do not use it for the content itself, only for controls that sit above it.
- `UIDesignRequiresCompatibility` keeps the old look for a while. It is ignored when you build for macOS 27 or newer ([Apple](https://developer.apple.com/documentation/bundleresources/information-property-list/uidesignrequirescompatibility)).

**Check your app on each macOS that you support.** The same code looks different on macOS 15 and 27.

## Old code you will find

| Older | Use now |
|---|---|
| `ObservableObject`, `@Published`, `@StateObject` | `@Observable` with `@State`, from macOS 14 |
| `NavigationView` | `NavigationSplitView` or `NavigationStack` |
| `PreviewProvider` | `#Preview`, in Xcode |
| `NSApplication.shared.activate(ignoringOtherApps: true)` | `NSApplication.shared.activate()` |
| Storyboards and `.xib` files | SwiftUI views, in new apps |

**With Xcode 27, do not give a `@State` value twice.** If you set it in `init`, leave out the default value ([Apple](https://developer.apple.com/documentation/technotes/tn3211-resolving-swiftui-source-incompatibilities-for-state-and-contentbuilder)). ![](../assets/icons/book-open.svg)

---

Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

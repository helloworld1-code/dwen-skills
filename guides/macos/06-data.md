Previous: [SwiftUI ideas you need](05-swiftui.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

# ![Save and load data](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/macos/06-data.svg)

Keep settings, files, records and secrets on the Mac, and load data from the internet.

**On this page:** [Where to save it](#where-to-save-it) · [Settings](#settings) · [A file](#a-file) · [Records](#records) · [Secrets](#secrets) · [The sandbox](#the-sandbox) · [Load from the internet](#load-from-the-internet) · [Do you need a server?](#do-you-need-a-server)

## Where to save it

| What | Use |
|---|---|
| A small setting, such as a default tip | `@AppStorage` |
| A little data of your own | A JSON file in Application Support |
| Records, such as tasks or notes | SQLite, used in [Project 2](04-task-list.md), or SwiftData |
| Files that people make and keep | Let them choose the place, with a Save window |
| Passwords and login tokens | The Keychain |
| Data shared between people | A server |

**Do not fill people's Documents folder.** Files that only your app understands belong in Application Support.

## Settings

![](../assets/icons/circle-check.svg) The compiler accepted this example.

```swift
struct TipSetting: View {
    @AppStorage("defaultTip") private var defaultTip = 10

    var body: some View {
        Stepper("Default tip: \(defaultTip)%", value: $defaultTip, in: 0...30, step: 5)
    }
}
```

The value is still there after the app closes. **Do not store anything private this way.** It is saved without encryption ([Apple](https://developer.apple.com/documentation/foundation/userdefaults)).

## A file

![](../assets/icons/circle-check.svg) Save this as `notes.swift` and run it with `swift notes.swift`. It saves two notes in a temporary folder and reads them back.

```swift
import Foundation

struct Note: Codable {
    var text: String
    var created = Date()
}

struct NoteFile {
    let url: URL

    func save(_ notes: [Note]) throws {
        let folder = url.deletingLastPathComponent()
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try JSONEncoder().encode(notes).write(to: url, options: .atomic)
    }

    func load() throws -> [Note] {
        guard FileManager.default.fileExists(atPath: url.path) else { return [] }
        return try JSONDecoder().decode([Note].self, from: Data(contentsOf: url))
    }
}

let file = NoteFile(url: .temporaryDirectory.appending(path: "NotesExample/notes.json"))
try file.save([Note(text: "Buy rice"), Note(text: "Call home")])
print(try file.load().map(\.text))
```

You should see:

```text
["Buy rice", "Call home"]
```

- In an app, use `.applicationSupportDirectory` in place of `.temporaryDirectory`, which macOS empties by itself.
- **`.atomic`** writes a new file first and then swaps it in. If the Mac loses power halfway, the old file is still whole.
- **A missing file is normal** the first time. A damaged file is not: show a message, and do not write over it.

## Records

[Project 2](04-task-list.md#the-database) uses SQLite directly, and works without Xcode.

![](../assets/icons/circle-check.svg) **SwiftData** is Apple's toolkit for records in SwiftUI. It needs macOS 14 or newer, and it did not build here with the Command Line Tools alone. The compiler accepted this example with Xcode 27.3, but it was not used in an app:

```swift
import SwiftData
import SwiftUI

@Model
final class Book {
    var title: String
    var added = Date.now

    init(title: String) {
        self.title = title
    }
}

struct BookList: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Book.added) private var books: [Book]

    var body: some View {
        List(books) { book in Text(book.title) }
            .toolbar {
                Button("Add") { context.insert(Book(title: "New book")) }
            }
    }
}
```

Then tell the app where to keep the books:

```swift
WindowGroup {
    BookList()
}
.modelContainer(for: Book.self)
```

| | SQLite | SwiftData |
|---|---|---|
| Works without Xcode | Yes | No |
| You write | SQL | Only Swift |
| The window updates by itself | You do it, as in Project 2 | Yes, with `@Query` |
| Other programs can read the file | Easily | The layout is Apple's own |

**Plan for change.** People's Macs hold the old version of your data. For SwiftData, read about [migration plans](https://developer.apple.com/documentation/swiftdata/schemamigrationplan) before you rename or remove a field.

## Secrets

Use the **Keychain** for passwords and login tokens. It is an encrypted store run by macOS.

macOS has two of them. Apple highly recommends the newer one: add `kSecUseDataProtectionKeychain` with the value `true` to every keychain call. It needs a signed app with the right permission, so a plain `swift run` program cannot rely on it ([Apple](https://developer.apple.com/documentation/technotes/tn3137-on-mac-keychains)). ![](../assets/icons/book-open.svg)

**Never put a private key for a paid service inside your app.** People can take an app apart and read what is in it. Keep that key on a server, and let the app ask your server.

## The sandbox

The **App Sandbox** is a fence around your app. It can only use its own folder and what you ask for. It limits the damage if someone finds a hole in your app.

| | Needed? |
|---|---|
| Mac App Store | Yes, always |
| Shared from your own website | No, but Apple recommends it |
| `swift run`, and `make-app.sh` in this guide | Not used |

![](../assets/icons/book-open.svg) In Xcode, open your target, then **Signing & Capabilities**, **App Sandbox**. New Mac app projects already have it. Tick only what you need:

| Your app wants to | Setting | Entitlement |
|---|---|---|
| Load from the internet | Outgoing Connections (Client) | `com.apple.security.network.client` |
| Open or save files that people choose | User Selected File: Read/Write | `com.apple.security.files.user-selected.read-write` |

Without the right one, correct code still fails, often with "Operation not permitted" ([Apple](https://developer.apple.com/documentation/security/discovering-and-diagnosing-app-sandbox-violations)).

**Your data moves.** In the sandbox, `applicationSupportDirectory` points inside `~/Library/Containers`. The code stays the same, but data that you saved without the sandbox is not there. Decide early.

**To open a chosen file again after a restart**, save a security-scoped bookmark, not just the path ([Apple](https://developer.apple.com/documentation/security/accessing-files-from-the-macos-app-sandbox)).

**Desktop, Documents and Downloads:** macOS asks the person the first time an app reads them, also without the sandbox. It does not ask for a file that they chose in an Open window ([Apple](https://developer.apple.com/documentation/bundleresources/information-property-list/nsdesktopfolderusagedescription)).

## Load from the internet

![](../assets/icons/circle-check.svg) Save this as `load.swift` and run it with `swift load.swift`. It asks GitHub for public facts about the Swift project.

```swift
import Foundation

struct Repo: Codable {
    let name: String
    let language: String?
}

enum LoadError: Error { case badStatus(Int) }

func loadRepo() async throws -> Repo {
    let url = URL(string: "https://api.github.com/repos/swiftlang/swift")!
    let (data, response) = try await URLSession.shared.data(from: url)
    let status = (response as? HTTPURLResponse)?.statusCode ?? 0
    guard status == 200 else { throw LoadError.badStatus(status) }
    return try JSONDecoder().decode(Repo.self, from: data)
}

do {
    let repo = try await loadRepo()
    print("\(repo.name) is mostly written in \(repo.language ?? "an unknown language")")
} catch {
    print("Could not load: \(error)")
}
```

What to copy from it:

- **Check the status code.** A reply does not mean success. `404` and `500` are replies too.
- **`Codable`** turns the reply into your own type. The names must match the names in the reply.
- **Handle the failure.** Show a message and a way to try again.

In a window, start the work with [`.task`](05-swiftui.md#slow-work). Use `https`: macOS blocks plain `http` addresses in apps by default ([Apple](https://developer.apple.com/documentation/security/preventing-insecure-network-connections)).

## Do you need a server?

Not for notes, timers or calculators. Data on the Mac is simpler, faster and more private.

You need one when people share data, sign in on several devices, or when you must keep a key secret. The web guide shows how to build one in [The server and the database](../web/06-server.md), and a Mac app can use the same API.

---

Previous: [SwiftUI ideas you need](05-swiftui.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

Previous: [SwiftUI ideas you need](05-swiftui.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

# ![Save and load data](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/06-data.svg)

Keep settings, records and secrets on the phone, and load data from the internet.

**On this page:** [Where to save it](#where-to-save-it) · [Settings](#settings) · [Records](#records) · [Secrets](#secrets) · [Load from the internet](#load-from-the-internet) · [Do you need a server?](#do-you-need-a-server)

## Where to save it

| What | Swift | Expo |
|---|---|---|
| A small setting, such as a default tip | `@AppStorage` | [`expo-sqlite` key-value storage](https://docs.expo.dev/versions/latest/sdk/sqlite/) |
| Records, such as tasks or notes | SwiftData | `expo-sqlite`, used in [Project 2](04-expo.md) |
| Passwords and login tokens | Keychain | [`expo-secure-store`](https://docs.expo.dev/versions/latest/sdk/securestore/) |
| Photos and large files | The app's files, with the file name in the database | [`expo-file-system`](https://docs.expo.dev/versions/latest/sdk/filesystem/) |
| Data shared between people | A server | A server |

## Settings

![](../assets/icons/circle-check.svg) The compiler accepted this example on a Mac.

```swift
struct TipSetting: View {
    @AppStorage("defaultTip") private var defaultTip = 10

    var body: some View {
        Stepper("Default tip: \(defaultTip)%", value: $defaultTip, in: 0...30, step: 5)
    }
}
```

The value is still there after the app closes. **Do not store anything private this way.** It is saved without encryption ([Apple](https://developer.apple.com/documentation/foundation/userdefaults)).

## Records

![](../assets/icons/book-open.svg) **SwiftData** is Apple's database toolkit for SwiftUI. It needs iOS 17 or newer, and Xcode to build it. The Command Line Tools alone cannot.

```swift
import SwiftData
import SwiftUI

@Model
final class Note {
    var text: String
    var created: Date

    init(text: String) {
        self.text = text
        self.created = .now
    }
}

struct NoteList: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.created) private var notes: [Note]

    var body: some View {
        List {
            ForEach(notes) { note in Text(note.text) }
            Button("Add note") { context.insert(Note(text: "New note")) }
        }
    }
}
```

Then tell the app where to keep the notes:

```swift
WindowGroup {
    NoteList()
}
.modelContainer(for: Note.self)
```

- `@Model` makes a class that can be saved.
- `@Query` reads the records and updates the screen when they change.
- `modelContainer` opens the database. It saves to the phone unless you ask for memory only.

**Plan for change.** Once people use your app, their phones hold the old version of your data. Before you rename or remove a field, install the old version, add data, then update to the new version and check that nothing is lost.

## Secrets

Use the **Keychain** for passwords and login tokens. It is an encrypted store run by the system ([Apple](https://developer.apple.com/documentation/security/keychain-services)).

**Never put a private key for a paid service inside your app.** People can take an app apart and read what is in it. Keep that key on a server, and let the app ask your server.

## Load from the internet

![](../assets/icons/circle-check.svg) Save this as `load.swift` and run it with `swift load.swift`. It asks GitHub for public facts about the Swift project. This ran on a Mac. On Windows or Linux, add `import FoundationNetworking` under the first line (not tested).

```swift
import Foundation

struct Repo: Codable {
    let name: String
    let stargazers_count: Int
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
    print("\(repo.name) has \(repo.stargazers_count) stars")
} catch {
    print("Could not load: \(error)")
}
```

You should see a line such as `swift has 70748 stars`. The number changes.

What to copy from it:

- **Check the status code.** A reply does not mean success. `404` and `500` are replies too.
- **`Codable`** turns the reply into your own type. The names must match the names in the reply.
- **Handle the failure.** Phones lose their connection often. Show a message and a way to try again.

In a SwiftUI screen, start the work with `.task { }`. SwiftUI stops it if the person leaves the screen.

**Use `https`.** iPhone apps block plain `http` addresses by default ([Apple](https://developer.apple.com/documentation/security/preventing-insecure-network-connections)).

## Do you need a server?

Not for notes, timers or calculators. Data on the phone is simpler, faster and more private.

You need one when people share data, sign in on several devices, or when you must keep a key secret. The web guide shows how to build one in [The server and the database](../web/06-server.md), and an iPhone app can use the same API.

---

Previous: [SwiftUI ideas you need](05-swiftui.md) · [All pages](README.md) · Next: [Test and protect your app](07-quality.md)

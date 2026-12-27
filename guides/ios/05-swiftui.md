Previous: [Project 2: an app from any computer](04-expo.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

# ![SwiftUI ideas you need](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/ios/05-swiftui.svg)

How screens, state and movement between screens work in SwiftUI.

**On this page:** [Views](#views) · [State](#state) · [Share a value](#share-a-value) · [Share data between screens](#share-data-between-screens) · [Lists and navigation](#lists-and-navigation) · [Which one do I use?](#which-one-do-i-use) · [Older iPhones](#older-iphones) · [Liquid Glass](#liquid-glass)

![](../assets/icons/circle-check.svg) The Swift compiler accepted the examples on this page on a Mac, except the last one, which needs a newer Apple SDK. They are pieces of code to put into a project, not full apps.

## Views

A **view** is one piece of the screen. Small views join to make bigger ones. You describe how the screen should look for the current data, and SwiftUI does the drawing.

| View | Use it for |
|---|---|
| `VStack`, `HStack`, `ZStack` | Placing things down, across, or on top of each other |
| `Text`, `Image` | Words and pictures |
| `Button`, `Toggle`, `Picker`, `TextField` | Things people use |
| `Form` | Settings and data entry |
| `List` | Rows that scroll |
| `NavigationStack` | Moving between screens |

The words after a view, such as `.padding()` or `.bold()`, are **modifiers**. Their order matters: padding and then a background is not the same as a background and then padding.

## State

`@State` is a value that one view owns. When it changes, SwiftUI updates the view. Make it `private`.

```swift
struct Counter: View {
    @State private var count = 0

    var body: some View {
        Button("Tapped \(count) times") { count += 1 }
    }
}
```

## Share a value

`@Binding` lets a smaller view change a value that its parent owns. The parent passes it with `$`.

```swift
struct AlertSwitch: View {
    @Binding var isOn: Bool

    var body: some View {
        Toggle("Alerts", isOn: $isOn)
    }
}
```

Keep one owner for each value. Two copies of the same value will disagree sooner or later.

## Share data between screens

For data used in more than one place, make a class with `@Observable`. It needs iOS 17 or newer.

```swift
@Observable
final class Settings {
    var alerts = true
}

struct SettingsScreen: View {
    @State private var settings = Settings()

    var body: some View {
        Form {
            AlertSwitch(isOn: $settings.alerts)
        }
    }
}
```

Older tutorials use `ObservableObject`, `@Published` and `@StateObject`. They still work, but use `@Observable` in new apps.

## Lists and navigation

```swift
struct Recipe: Identifiable, Hashable {
    let id: Int
    let name: String
}

struct RecipeList: View {
    let recipes: [Recipe]

    var body: some View {
        NavigationStack {
            List(recipes) { recipe in
                NavigationLink(recipe.name, value: recipe)
            }
            .navigationTitle("Recipes")
            .navigationDestination(for: Recipe.self) { recipe in
                Text(recipe.name)
            }
        }
    }
}
```

`Identifiable` gives each row its own ID, so SwiftUI knows which row changed. `NavigationStack` needs iOS 16 or newer and replaces the older `NavigationView`.

## Which one do I use?

| You need | Use |
|---|---|
| A value for one view | `@State` |
| To change a value that a parent owns | `@Binding` |
| Data shared by several screens | A class with `@Observable` |
| A `$` link to a shared object you were given | `@Bindable` |
| System values, such as Dark Mode | `@Environment` |
| A small setting that is saved | `@AppStorage` |
| Saved records that the app shows | `@Query`, from [SwiftData](06-data.md#records) |

## Older iPhones

Your project has a **minimum iOS version**. A lower one reaches more phones, but you lose newer features. Starting at iOS 17 gives you `@Observable` and SwiftData.

To use something newer, check first. ![](../assets/icons/book-open.svg)

```swift
struct GlassLabel: View {
    var body: some View {
        if #available(iOS 26, macOS 26, *) {
            Text("New").padding().glassEffect()
        } else {
            Text("New").padding().background(.regularMaterial, in: .capsule)
        }
    }
}
```

## Liquid Glass

**Liquid Glass** is the see-through look that Apple added in iOS 26. ![](../assets/icons/book-open.svg)

- Standard bars, sheets and buttons get it by themselves when you build with a recent Xcode. Remove your own backgrounds behind them ([Apple](https://developer.apple.com/documentation/technologyoverviews/adopting-liquid-glass)).
- Add `glassEffect()` to a few of your own controls only. Too much glass makes text hard to read.
- There was a setting to keep the old look, `UIDesignRequiresCompatibility`. It is ignored when you build for iOS 27 or newer ([Apple](https://developer.apple.com/documentation/bundleresources/information-property-list/uidesignrequirescompatibility)).

**Learn more:** [Apple's Swift pathway](https://developer.apple.com/swift/get-started/) and the [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/), Apple's design rules.

---

Previous: [Project 2: an app from any computer](04-expo.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

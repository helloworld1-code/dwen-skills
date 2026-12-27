Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

# ![Compose ideas you need](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/05-compose.svg)

How screens, state and movement between screens work in Jetpack Compose.

**On this page:** [Composables](#composables) · [Modifiers](#modifiers) · [State](#state) · [Share a value](#share-a-value) · [Lists](#lists) · [Move between screens](#move-between-screens) · [Colours and Dark theme](#colours-and-dark-theme) · [Big and small screens](#big-and-small-screens) · [Which one do I use?](#which-one-do-i-use) · [Old code you will find](#old-code-you-will-find)

![](../assets/icons/circle-check.svg) The compiler accepted all the Kotlin on this page. They are pieces of code to put into a project, not full apps. Android Studio adds the `import` lines when you press **Alt + Enter** on a red word, or **Option + Return** on a Mac.

## Composables

A **composable** is a function that draws one piece of the screen. It has `@Composable` above it, and its name starts with a capital letter. You describe how the screen should look for the current data, and Compose does the drawing.

| Composable | Use it for |
|---|---|
| `Column`, `Row`, `Box` | Placing things down, across, or on top of each other |
| `Text`, `Image`, `Icon` | Words and pictures |
| `Button`, `Switch`, `Checkbox`, `OutlinedTextField` | Things people use |
| `LazyColumn` | Long lists that scroll |
| `Scaffold` | The frame of a screen: top bar, bottom bar and safe space around the edges |

These come from **Material 3**, Google's design system.

**See it without running it.** Put `@Preview` above a small composable that needs no data, and Android Studio draws it beside the code:

```kotlin
@Preview(showBackground = true)
@Composable
fun GreetingPreview() {
    Text("Hello, Android")
}
```

## Modifiers

A **modifier** changes size, space, colour or behaviour. The order matters. This one has colour behind the space. Swap the two lines, and the space stays empty:

```kotlin
@Composable
fun Badge(label: String) {
    Text(
        text = label,
        modifier = Modifier
            .background(MaterialTheme.colorScheme.primaryContainer)
            .padding(12.dp),
        color = MaterialTheme.colorScheme.onPrimaryContainer,
    )
}
```

`dp` is a size that looks the same on every phone. Use `sp` for text, because it also follows the text size that people choose.

## State

State is a value that can change. When it changes, Compose draws the parts that use it again.

```kotlin
@Composable
fun Counter() {
    var count by rememberSaveable { mutableIntStateOf(0) }
    Button(onClick = { count++ }) { Text("Tapped $count times") }
}
```

- `mutableIntStateOf` makes a value that Compose watches.
- `remember` keeps it when Compose draws again. Without it, the count goes back to 0 each time.
- `rememberSaveable` also keeps it when the phone is turned. It is not real storage. It is gone when someone swipes the app away ([Google](https://developer.android.com/develop/ui/compose/state)).

## Share a value

Give each value one owner. Pass the value **down**, and pass what happened **up**:

```kotlin
@Composable
fun AlertSwitch(isOn: Boolean, onChange: (Boolean) -> Unit) {
    Row(
        // The whole row is the switch, so a screen reader says "Alerts" with it.
        modifier = Modifier
            .toggleable(value = isOn, role = Role.Switch, onValueChange = onChange)
            .padding(16.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text("Alerts", Modifier.weight(1f))
        Switch(checked = isOn, onCheckedChange = null)
    }
}

@Composable
fun SettingsScreen() {
    var alerts by rememberSaveable { mutableStateOf(true) }
    AlertSwitch(isOn = alerts, onChange = { alerts = it })
}
```

Google calls this **state hoisting**. `AlertSwitch` keeps nothing itself, so it is easy to test and use again.

When data comes from a database or the internet, or a screen gets busy, move it to a [ViewModel](04-task-list.md#the-viewmodel).

## Lists

```kotlin
data class Recipe(val id: Int, val name: String)

@Composable
fun RecipeList(recipes: List<Recipe>, onOpen: (Recipe) -> Unit) {
    LazyColumn {
        items(recipes, key = { it.id }) { recipe ->
            Text(
                text = recipe.name,
                modifier = Modifier
                    .fillMaxWidth()
                    .clickable { onOpen(recipe) }
                    .padding(16.dp),
            )
        }
    }
}
```

`LazyColumn` only draws the rows you can see, so a thousand rows are no problem. The `key` tells Compose which row is which when the list changes.

## Move between screens

**Navigation 3** is the library that Google recommends for apps with more than one screen. You keep a list of open screens, the **back stack**. Add one to go forward. The Back button takes the last one off.

```kotlin
@Serializable
data object RecipesKey : NavKey

@Serializable
data class DetailKey(val name: String) : NavKey

@Composable
fun RecipeApp(recipes: List<Recipe>) {
    val backStack = rememberNavBackStack(RecipesKey)
    NavDisplay(
        backStack = backStack,
        onBack = { backStack.removeLastOrNull() },
        entryProvider = entryProvider {
            entry<RecipesKey> {
                RecipeList(recipes, onOpen = { backStack.add(DetailKey(it.name)) })
            }
            entry<DetailKey> { key -> Text(key.name) }
        },
    )
}
```

It needs `navigation3-runtime`, `navigation3-ui`, `kotlinx-serialization-core` and the Kotlin serialization plugin. Copy the current lines from [Google's setup page](https://developer.android.com/guide/navigation/navigation-3/get-started).

## Colours and Dark theme

Take colours from the theme, such as `MaterialTheme.colorScheme.primary`. Fixed colours often become hard to read in Dark theme. Each colour has a partner for the text on top of it: `primary` and `onPrimary`.

On Android 12 and newer, your app can also use the colours of the person's wallpaper:

```kotlin
@Composable
fun WallpaperTheme(content: @Composable () -> Unit) {
    val dark = isSystemInDarkTheme()
    val context = LocalContext.current
    val colors = when {
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && dark -> dynamicDarkColorScheme(context)
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> dynamicLightColorScheme(context)
        dark -> darkColorScheme()
        else -> lightColorScheme()
    }
    MaterialTheme(colorScheme = colors, content = content)
}
```

The check of `SDK_INT` is how you use something newer than your `minSdk`. Lint warns you when you forget it.

## Big and small screens

Android runs on small phones, tablets, foldables and Chromebooks.

- **You cannot lock a big screen to portrait.** For apps that target Android 16 or newer, Android ignores that on displays at least 600 dp wide. Games are the exception ([Google](https://developer.android.com/about/versions/16/behavior-changes-16)).
- **Your app draws behind the system bars.** From `targetSdk` 35 this is automatic on Android 15 and newer. Use `Scaffold` and its `innerPadding`, and `imePadding()` for the keyboard.
- **Use weights, not fixed widths.** `Modifier.weight(1f)` and `fillMaxWidth()` adapt by themselves.
- **Let it scroll.** With large text or a phone on its side, even a short form does not fit.

## Which one do I use?

| You need | Use |
|---|---|
| A value for one composable | `remember { mutableStateOf(...) }` |
| The same, kept when the phone is turned | `rememberSaveable` |
| A text field | `rememberTextFieldState()` |
| Data for a whole screen | A `ViewModel` with a `StateFlow` |
| To read a `StateFlow` on the screen | `collectAsStateWithLifecycle()` |
| Work when the screen opens | `LaunchedEffect` |
| System values, such as the language | `LocalConfiguration.current` |
| A small setting that is saved | [DataStore](06-data.md#settings) |
| Saved records | [Room](04-task-list.md#the-database) |

## Old code you will find

Android is old, so search results and AI tools often give you older ways. They may still work, but do not start with them.

| Older | Now |
|---|---|
| XML layouts, `findViewById`, `Activity` for each screen | Compose, with one activity |
| Java | Kotlin |
| `navigation-compose` | Navigation 3. The older one only gets critical fixes |
| `TextField(value, onValueChange)` | `TextField(state = rememberTextFieldState())` |
| `androidx.room` | `androidx.room3` |
| `SharedPreferences` | DataStore |
| `kapt` | KSP |
| `org.jetbrains.kotlin.android` in the build file | Nothing. The Android plugin includes Kotlin since version 9 |
| `isMinifyEnabled = true` | `optimization { enable = true }`, since Android plugin 9.3 |

---

Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

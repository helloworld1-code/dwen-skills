Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

# ![Kotlin basics](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/android/02-kotlin.svg)

The parts of Kotlin you need before your first app. You can run all of it in a browser, on any device.

**On this page:** [Try it](#try-it) · [What each part means](#what-each-part-means) · [The words you will meet](#the-words-you-will-meet) · [Where to learn more](#where-to-learn-more)

## Try it

**Kotlin** is the language that Google recommends for Android. **Jetpack Compose** is the toolkit you use, in Kotlin, to build screens. Learn a little Kotlin first.

Open [Kotlin Playground](https://play.kotlinlang.org/), replace the code there with this, and press **Run**: ![](../assets/icons/circle-check.svg)

```kotlin
// 1. A data class groups values that belong together.
data class Task(val title: String, val isDone: Boolean = false)

// 2. A function takes values in and gives one back.
fun openTitles(tasks: List<Task>): List<String> =
    tasks.filter { !it.isDone }.map { it.title }

// 3. A sealed interface lists every possible case.
sealed interface Screen {
    data object Loading : Screen
    data class Ready(val tasks: List<Task>) : Screen
    data class Failed(val reason: String) : Screen
}

fun main() {
    // 4. val never changes. var can change.
    val shop = "Corner Cafe"
    var visits = 0
    visits += 1
    println("$shop: visit $visits")

    val tasks = listOf(Task("Buy rice"), Task("Call home"))
    val updated = tasks.map { if (it.title == "Buy rice") it.copy(isDone = true) else it }
    println("Open: ${openTitles(updated)}")

    // 5. A type with ? can be null, which means "no value". Kotlin makes you check first.
    val typed = "12"
    val number: Int? = typed.toIntOrNull()
    println(if (number != null) "Number: $number" else "Not a number")

    // 6. when picks one case. The compiler tells you if you forget one.
    val screen: Screen = Screen.Ready(updated)
    val message = when (screen) {
        Screen.Loading -> "Loading"
        is Screen.Ready -> "Showing ${screen.tasks.size} tasks"
        is Screen.Failed -> "Error: ${screen.reason}"
    }
    println(message)
}
```

You should see:

```text
Corner Cafe: visit 1
Open: [Call home]
Number: 12
Showing 2 tasks
```

**Practice:** change `"12"` to `"twelve"` and run it again. Then add a third task that is already done. Guess the output before you look.

## What each part means

| Idea | In the example | Remember |
|---|---|---|
| Constant and variable | `val shop`, `var visits` | Use `val` until you need to change the value |
| Text with values inside | `"$shop"`, `"${tasks.size}"` | Use the curly brackets for anything longer than a name |
| Data class | `Task` | Two with the same values count as equal. `copy()` makes a changed copy |
| Function | `openTitles(tasks)` | The type after the colon is what it gives back |
| Lambda | `{ !it.isDone }` | A small function without a name. `it` is the value it gets |
| Nullable type | `Int?` | It may be `null`. Kotlin makes you check before you use it |
| Sealed interface and `when` | `Screen` | Lists every case, so you cannot forget one |

**Avoid `!!`**, as in `typed.toIntOrNull()!!`. It means "I promise this is not null", and the app crashes when the promise is wrong. Use an `if`, a safe call such as `task?.title`, or a default such as `number ?: 0`.

**Prefer `List` to `MutableList`.** A `List` cannot be changed through that name, so fewer parts of your app can surprise each other.

## The words you will meet

- **Class and object:** a class is a plan for making things. An `object` is a single thing that exists once.
- **Annotation:** a word that starts with `@`, such as `@Composable`. It gives tools extra information about the code under it.
- **Coroutine:** work that can pause without freezing the screen, such as reading a database. A function that can pause is marked `suspend`.
- **Flow:** a stream of values over time. The database in [Project 2](04-task-list.md) sends a new list each time something changes.
- **Package:** the address of your code, such as `com.example.tipcalculator`.

You do not need to master these today.

## Where to learn more

- [Kotlin tour](https://kotlinlang.org/docs/kotlin-tour-welcome.html): the official short course. It runs in the browser.
- [Kotlin docs](https://kotlinlang.org/docs/home.html): the full reference.
- [Android Basics with Compose](https://developer.android.com/courses/android-basics-compose/course): Google's free course for people who have never programmed.

---

Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

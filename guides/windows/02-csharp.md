Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

# ![C# basics](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/02-csharp.svg)

The parts of C# you need before your first app. This page works on Windows, Mac and Linux.

**On this page:** [Try it](#try-it) · [What each part means](#what-each-part-means) · [The words you will meet](#the-words-you-will-meet) · [Where to learn more](#where-to-learn-more)

## Try it

**C#**, said "C sharp", is the language. **.NET** is what runs it. You need the [.NET 10 SDK](01-setup.md#way-1-command-line).

Make a new, empty folder, outside the app from the last page. In it, make a file named `basics.cs` with this in it: ![](../assets/icons/circle-check.svg)

```csharp
// 1. A variable holds a value. var lets C# work out the type.
var shop = "Corner Cafe";
var visits = 0;
visits += 1;
Console.WriteLine($"{shop}: visit {visits}");

// 2. A list holds many values. LINQ asks it questions.
List<TaskItem> tasks = [new("Buy rice"), new("Call home")];
tasks[0] = tasks[0] with { IsDone = true };
var open = tasks.Where(task => !task.IsDone).Select(task => task.Title);
Console.WriteLine($"Open: {string.Join(", ", open)}");

// 3. A type with ? can be null, which means "no value". Check before you use it.
int? number = ReadNumber("12");
Console.WriteLine(number is null ? "Not a number" : $"Number: {number}");

// 4. A switch picks one case. The _ line catches everything else.
var message = tasks.Count switch
{
    0 => "Nothing to show",
    1 => "Showing 1 task",
    _ => $"Showing {tasks.Count} tasks",
};
Console.WriteLine(message);

// 5. A method takes values in and gives one back.
static int? ReadNumber(string text) => int.TryParse(text, out var value) ? value : null;

// 6. A record groups values that belong together. Types come last in this kind of file.
record TaskItem(string Title, bool IsDone = false);
```

Open a terminal in that folder and run it. If the folder also holds a project (`.csproj`), .NET starts that project and not your file:

```powershell
dotnet run basics.cs
```

You should see:

```text
Corner Cafe: visit 1
Open: Call home
Number: 12
Showing 2 tasks
```

The first run is slow, because .NET prepares the file. This way of running one file is new in .NET 10. Older tutorials make a whole project first.

**Practice:** change `"12"` to `"twelve"` and run it again. Then add a third task that is already done. Guess the output before you look.

## What each part means

| Idea | In the example | Remember |
|---|---|---|
| Variable | `var shop`, `var visits` | The type cannot change later. `shop` stays text |
| Text with values inside | `$"{shop}"` | The `$` before the quotes makes it work |
| Record | `TaskItem` | Two with the same values count as equal. `with` makes a changed copy |
| Method | `ReadNumber(text)` | The type before the name is what it gives back |
| Lambda | `task => !task.IsDone` | A small method without a name. Read `=>` as "goes to" |
| Nullable type | `int?` | It may be `null`. C# warns you when you forget to check |
| Switch | `tasks.Count switch` | Each line is a case and its answer |

**Take the null warnings seriously.** A green line about `null` is often a crash that has not happened yet.

**Use `decimal` for money.** A `double` stores most decimals as a near value, so small errors can build up. Write `99.50m`. The `m` means decimal.

## The words you will meet

- **Class and object:** a class is a plan. An object is one thing made from it, with `new`.
- **Property:** a value that belongs to an object, such as `task.Title`. `{ get; set; }` means that you can read it and change it.
- **`partial`:** the class is written in more than one file. WinUI uses this a lot. You write one part, and the tools write the other.
- **Event:** something that happened, such as a click. You add a method to it with `+=`.
- **`async` and `await`:** wait for slow work without freezing the window. See [Slow work](05-winui.md#slow-work).
- **Namespace:** the family name of your code. `using` lets you leave it out.
- **NuGet package:** code from other people that you add to your project.

You do not need to master these today.

## Where to learn more

- [Get started with C#, part 1](https://learn.microsoft.com/en-us/training/paths/get-started-c-sharp-part-1/): Microsoft's free course for people who have never programmed.
- [Tour of C#](https://learn.microsoft.com/en-us/dotnet/csharp/tour-of-csharp/tutorials/): short exercises, in Codespaces or on your computer.
- [C# docs](https://learn.microsoft.com/en-us/dotnet/csharp/): the full reference.

---

Previous: [Set up your computer](01-setup.md) · [All pages](README.md) · Next: [Project 1: your first app](03-first-app.md)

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

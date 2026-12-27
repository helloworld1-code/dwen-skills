Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

# ![WinUI ideas you need](https://cdn.jsdelivr.net/gh/helloworld1-code/dwen-skills@main/guides/assets/banners/windows/05-winui.svg)

How windows, data and pages work in WinUI 3.

**On this page:** [XAML](#xaml) · [Layout](#layout) · [Show data](#show-data) · [Lists](#lists) · [Move between pages](#move-between-pages) · [Colours and dark mode](#colours-and-dark-mode) · [Slow work](#slow-work) · [Big and small windows](#big-and-small-windows) · [Which one do I use?](#which-one-do-i-use) · [Old code you will find](#old-code-you-will-find)

![](../assets/icons/circle-check.svg) The compiler accepted all the code on this page. They are pieces to put into a page of your app, not full apps. Visual Studio adds a missing `using` line when you press **Ctrl + .** on a red word.

## XAML

**XAML** describes what is in a window. Each tag makes one object, and each attribute sets one property. So `<Button Content="Add" />` does the same as `new Button { Content = "Add" }` in C#.

| Control | Use it for |
|---|---|
| `Grid`, `StackPanel` | Placing things in rows and columns, or one after another |
| `TextBlock`, `Image` | Words and pictures |
| `Button`, `CheckBox`, `TextBox`, `NumberBox`, `ComboBox` | Things people use |
| `ListView` | Lists that scroll |
| `InfoBar`, `ContentDialog` | A message in the page, or a question on top of it |

**See them all in one app.** Microsoft's free [WinUI Gallery](https://apps.microsoft.com/detail/9P3JFPWWDZRC) shows each control with its code.

**There is no drag-and-drop designer for WinUI 3.** Start the app with **F5** and use **XAML Hot Reload**: change the XAML, and the open window changes too ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/ui/xaml-runtime-design-tools)).

## Layout

```xml
<Grid ColumnSpacing="8">
    <Grid.ColumnDefinitions>
        <ColumnDefinition Width="*" />
        <ColumnDefinition Width="Auto" />
    </Grid.ColumnDefinitions>
    <TextBox Header="Search" />
    <Button Grid.Column="1" VerticalAlignment="Bottom" Content="Find" />
</Grid>
```

- `Auto` means "as big as what is inside".
- `*` means "take the space that is left". `2*` takes twice as much as `*`.
- `Margin` is space outside a control. `Padding` is space inside it.

**Avoid fixed sizes for text.** People can make text up to 225% larger in Windows. With `Auto` and `*`, your window grows with it ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/input/text-scaling)).

## Show data

A view model holds the values. The page shows them with `x:Bind`:

```csharp
public partial class CounterViewModel : ObservableObject
{
    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(Label))]
    public partial int Count { get; set; }

    public string Label => $"Clicked {Count} times";

    [RelayCommand]
    private void Add() => Count++;
}
```

In the page's `.xaml.cs` file:

```csharp
public CounterViewModel Counter { get; } = new();
```

In the page's `.xaml` file:

```xml
<Button Command="{x:Bind Counter.AddCommand}" Content="{x:Bind Counter.Label, Mode=OneWay}" />
```

This uses the `CommunityToolkit.Mvvm` package. Add it with `dotnet add package CommunityToolkit.Mvvm`.

**Nothing changes on the screen? Check the mode.** This is the most common mistake:

| Mode | What it does |
|---|---|
| `OneTime` | Reads the value once. **This is the default of `x:Bind`** |
| `OneWay` | Follows the value when it changes |
| `TwoWay` | Also sends back what the person types or ticks |

`x:Bind` is checked while you build, so a spelling mistake stops the build. The older `{Binding}` is only checked while the app runs, and its default is `OneWay` ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/platform/xaml/x-bind-markup-extension)).

## Lists

```csharp
public class Recipe(string name, int minutes)
{
    public string Name { get; } = name;
    public int Minutes { get; } = minutes;
    public override string ToString() => Name; // Screen readers read this for each line.
}
```

```csharp
public ObservableCollection<Recipe> Recipes { get; } = [new("Pancakes", 20), new("Soup", 45)];
```

```xml
<ListView ItemsSource="{x:Bind Recipes}">
    <ListView.ItemTemplate>
        <DataTemplate x:DataType="local:Recipe">
            <TextBlock Text="{x:Bind Name}" TextWrapping="Wrap" />
        </DataTemplate>
    </ListView.ItemTemplate>
</ListView>
```

- `local:` means your own code. If the build does not know it, add `xmlns:local="using:YourAppName"` to the `<Page>` tag at the top. The page of Project 1 does not have that line.
- `ObservableCollection` tells the list when you add or remove a line. A plain `List` does not.
- **Use a `class` here, not a `record`.** A short record such as `record Recipe(string Name)` stops the build with error `CS8852` when a `DataTemplate` names it.
- `DataTemplate` is the look of one line. `x:DataType` says what is in it.
- **Do not put a `ListView` inside a `ScrollViewer` or a `StackPanel`.** It then makes every line at once, and long lists get slow.

## Move between pages

`NavigationView` gives you a menu. `Frame` is the place where pages appear.

```xml
<NavigationView IsSettingsVisible="False" SelectionChanged="Menu_SelectionChanged">
    <NavigationView.MenuItems>
        <NavigationViewItem Content="Recipes" Tag="Recipes" />
        <NavigationViewItem Content="About" Tag="About" />
    </NavigationView.MenuItems>
    <Frame x:Name="MenuFrame" />
</NavigationView>
```

```csharp
private void Menu_SelectionChanged(NavigationView sender, NavigationViewSelectionChangedEventArgs args)
{
    var page = args.SelectedItemContainer?.Tag switch
    {
        "About" => typeof(AboutPage),
        _ => typeof(RecipesPage),
    };
    MenuFrame.Navigate(page);
}
```

**Make the two pages first, or this does not build.** In Visual Studio, use **Add**, **New Item**. In the terminal, go to the project folder and type this, then the same for `RecipesPage` ![](../assets/icons/circle-check.svg):

```powershell
dotnet new winui-page -n AboutPage --project ./YourApp.csproj
```

The menu moves by itself when the window gets narrow. Microsoft suggests a menu at the top for five or fewer pages, and on the left for five to ten ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/develop/ui/controls/navigationview)).

## Colours and dark mode

Take colours from the theme. A fixed `White` or `#333333` often becomes hard to read in dark mode.

```xml
<Border Padding="16" Background="{ThemeResource CardBackgroundFillColorDefaultBrush}" CornerRadius="8">
    <TextBlock Foreground="{ThemeResource TextFillColorPrimaryBrush}" Text="I follow light and dark mode" />
</Border>
```

- `ThemeResource` follows a theme change while the app is open. `StaticResource` is read once.
- **Contrast themes** are a third look, for people who need strong contrast. Built-in controls support them. If you make your own colours, add a version for them ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/design/accessibility/high-contrast-themes)).
- **Mica** is the soft window background of Windows 11. Both examples use it. On Windows 10 it becomes a plain colour.

## Slow work

One thread, the **UI thread**, draws the window and reacts to clicks. If you keep it busy, the window freezes.

```xml
<StackPanel Spacing="8">
    <Button x:Name="CountButton" Click="CountButton_Click" Content="Count prime numbers" />
    <TextBlock x:Name="ResultText" />
</StackPanel>
```

```csharp
private async void CountButton_Click(object sender, RoutedEventArgs e)
{
    CountButton.IsEnabled = false;
    var found = await Task.Run(() => Enumerable.Range(2, 2_000_000).Count(IsPrime));
    ResultText.Text = $"Found {found}";
    CountButton.IsEnabled = true;
}

private static bool IsPrime(int number) =>
    Enumerable.Range(2, (int)Math.Sqrt(number) - 1).All(divider => number % divider != 0);
```

- `Task.Run` moves heavy work to another thread.
- `await` waits without freezing. After it, you are back on the UI thread and may change the window.
- **`await` alone does not move heavy work.** For files and the internet it is enough. For calculations, you need `Task.Run`.
- Use `async void` only for events such as a click. Everywhere else, use `async Task`.
- From another thread, you may not touch the window. Hand the change back with `DispatcherQueue.TryEnqueue(() => { ... })`.

## Big and small windows

- **People resize windows.** Try yours very narrow, very wide, and snapped to half the screen.
- **Let it scroll.** Put a form in a `ScrollViewer`, as in [Project 1](03-first-app.md). With large text, even a short form does not fit.
- **Limit the width.** Long lines are hard to read. Both examples use `MaxWidth`.
- **Try 100%, 150% and 200% scale** in **Settings**, **System**, **Display**.

## Which one do I use?

| You need | Use |
|---|---|
| A tiny window with one form | `x:Name` and code-behind, as in [Project 1](03-first-app.md) |
| Lists, saving, several pages | A view model with `x:Bind`, as in [Project 2](04-task-list.md) |
| A message about the page | `InfoBar` |
| A question that must be answered first | `ContentDialog`. Set its `XamlRoot`, or it does not open |
| A small setting that is saved | [A settings file](06-data.md#settings) |
| Saved records | [SQLite](04-task-list.md#the-database) |
| Words in several languages | `.resw` files and `x:Uid` ([Microsoft](https://learn.microsoft.com/en-us/windows/apps/windows-app-sdk/mrtcore/localize-strings)) |

## Old code you will find

Windows is old, so search results and AI tools often give you older ways. Look at the names:

| Older | Now, in WinUI 3 |
|---|---|
| `Windows.UI.Xaml` (UWP) or `System.Windows` (WPF) | `Microsoft.UI.Xaml` |
| `CoreDispatcher.RunAsync`, `Dispatcher.Invoke` | `DispatcherQueue.TryEnqueue` |
| `Window.Current` | Keep your own reference to the window |
| `MessageBox.Show` | `ContentDialog` |
| `[ObservableProperty] private string name;` | `[ObservableProperty] public partial string Name { get; set; }` |
| `<LangVersion>preview</LangVersion>` for that property | Nothing. C# 14 and toolkit 8.4.1 do not need it |
| `net8.0-windows...` | `net10.0-windows...` |

---

Previous: [Project 2: a task list that remembers](04-task-list.md) · [All pages](README.md) · Next: [Save and load data](06-data.md)

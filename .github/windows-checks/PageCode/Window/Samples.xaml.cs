using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
namespace PageCode;
public sealed partial class Samples : Page
{
    public Samples() => InitializeComponent();
public CounterViewModel Counter { get; } = new();

public ObservableCollection<Recipe> Recipes { get; } = [new("Pancakes", 20), new("Soup", 45)];

private void Menu_SelectionChanged(NavigationView sender, NavigationViewSelectionChangedEventArgs args)
{
    var page = args.SelectedItemContainer?.Tag switch
    {
        "About" => typeof(AboutPage),
        _ => typeof(RecipesPage),
    };
    MenuFrame.Navigate(page);
}

private async void CountButton_Click(object sender, RoutedEventArgs e)
{
    CountButton.IsEnabled = false;
    var found = await Task.Run(() => Enumerable.Range(2, 2_000_000).Count(IsPrime));
    ResultText.Text = $"Found {found}";
    CountButton.IsEnabled = true;
}

private static bool IsPrime(int number) =>
    Enumerable.Range(2, (int)Math.Sqrt(number) - 1).All(divider => number % divider != 0);
}

using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
namespace PageCode;
public partial class CounterViewModel : ObservableObject
{
    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(Label))]
    public partial int Count { get; set; }

    public string Label => $"Clicked {Count} times";

    [RelayCommand]
    private void Add() => Count++;
}

public record Recipe(string Name, int Minutes)
{
    public override string ToString() => Name; // Screen readers read this for each line.
}

using Microsoft.UI.Xaml.Controls;

namespace TipCalculator;

public sealed partial class MainPage : Page
{
    private static readonly int[] Percents = [0, 5, 10, 15, 20];

    public MainPage()
    {
        InitializeComponent();
        BillBox.TextChanged += (_, _) => ShowResult();
        PercentChoice.SelectionChanged += (_, _) => ShowResult();
        ShowResult();
    }

    private void ShowResult()
    {
        var bill = Tip.ParseBill(BillBox.Text);
        ErrorBar.Message = $"Enter an amount such as 850 or {99.5m:N2}.";
        ErrorBar.IsOpen = bill is null && BillBox.Text.Length > 0;

        // For a moment nothing is selected when you change the choice.
        if (bill is null || PercentChoice.SelectedIndex < 0)
        {
            TipText.Text = TotalText.Text = "Enter a bill";
            return;
        }

        var tip = new Tip(bill.Value, Percents[PercentChoice.SelectedIndex]);
        TipText.Text = tip.Amount.ToString("N2");
        TotalText.Text = tip.Total.ToString("N2");
    }
}

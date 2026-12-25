using FlaUI.Core.AutomationElements;
using FlaUI.Core.Definitions;
using FlaUI.Core.Input;
using FlaUI.Core.WindowsAPI;

namespace UITests;

[TestClass]
[DoNotParallelize]
public class AppTests
{
    private static string Exe(string variable) =>
        Environment.GetEnvironmentVariable(variable)
        ?? throw new InvalidOperationException($"Set {variable} to the full path of the app's .exe file.");

    [TestMethod]
    public void TipCalculator()
    {
        using var app = new RunningApp(Exe("TIP_CALCULATOR"));
        app.CheckAccessibility();

        var bill = app.Find("Bill", ControlType.Edit).AsTextBox();
        bill.Text = "1.2.3";
        app.WaitForText("Enter an amount such as 850 or 99.50.");
        app.KeepPicture("tip-calculator-error");
        app.CheckAccessibility();

        bill.Text = "850";
        app.WaitForText("85.00");
        app.WaitForText("935.00");
        app.KeepPicture("tip-calculator");

        app.Find("20%", ControlType.RadioButton).AsRadioButton().IsChecked = true;
        app.WaitForText("170.00");
        app.WaitForText("1,020.00");
    }

    [TestMethod]
    public void TaskList()
    {
        var folder = Directory.CreateTempSubdirectory("task-list-ui-").FullName;
        Environment.SetEnvironmentVariable("TASK_LIST_FOLDER", folder);

        using (var app = new RunningApp(Exe("TASK_LIST")))
        {
            app.WaitForText("No tasks yet.");
            var add = app.Find("Add task", ControlType.Button).AsButton();
            add.Invoke();
            app.WaitForText("Write a task first.");
            app.CheckAccessibility();

            var box = app.Find("New task", ControlType.Edit).AsTextBox();
            box.Text = "Buy rice";
            add.Invoke();
            app.Find("Buy rice", ControlType.CheckBox);

            // The second task uses the keyboard only.
            app.Focus(box);
            Keyboard.Type("Call home");
            Keyboard.Press(VirtualKeyShort.ENTER);
            app.Find("Call home", ControlType.CheckBox);
            app.WaitForText("2 left to do");

            app.Find("Buy rice", ControlType.CheckBox).AsCheckBox().Toggle();
            app.WaitForText("1 left to do");
            app.KeepPicture("task-list");
            app.CheckAccessibility();
        }

        // Close the app, open it again, and the list is still there.
        using (var app = new RunningApp(Exe("TASK_LIST")))
        {
            app.WaitForText("1 left to do");
            Assert.IsTrue(app.Find("Buy rice", ControlType.CheckBox).AsCheckBox().IsChecked);
            Assert.IsFalse(app.Find("Call home", ControlType.CheckBox).AsCheckBox().IsChecked);

            app.Find("Delete Buy rice", ControlType.Button).AsButton().Invoke();
            app.WaitUntilGone("Buy rice", ControlType.CheckBox);
            app.Find("Delete Call home", ControlType.Button).AsButton().Invoke();
            app.WaitForText("No tasks yet.");
        }
    }
}

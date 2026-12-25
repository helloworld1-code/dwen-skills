"""Copies the C# and XAML out of the guide's pages, so that the check can build and run it."""
import re
from pathlib import Path

here = Path(__file__).parent
pages = here.parents[2] / "guides" / "windows"


def blocks(page, language):
    found = re.findall(rf"^```{language}\n(.*?)^```", (pages / page).read_text(encoding="utf-8"), re.S | re.M)
    assert found, f"{page} has no {language}"
    print(page, len(found), language, "pieces")
    return found


def save(name, text):
    target = here / name
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(text, encoding="utf-8")


# Page 2: a whole file, and what it should print.
save("Basics/basics.cs", blocks("02-csharp.md", "csharp")[0])
save("Basics/expected.txt", blocks("02-csharp.md", "text")[0])

# Page 6: whole classes.
save("Data/Code.cs", "\n".join([
    "using System.Net.Http.Json;",
    "using System.Text.Json;",
    "using System.Text.Json.Serialization;",
    "namespace PageCode;",
    *blocks("06-data.md", "csharp"),
]))

# Page 5: whole classes go in one file. The other pieces go into one page with all the XAML.
usings = """using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
namespace PageCode;
"""
code = blocks("05-winui.md", "csharp")
whole = [b for b in code if re.match(r"public (partial )?(class|record) ", b)]
save("Window/Types.cs", usings + "\n".join(whole))
save("Window/Samples.xaml.cs", usings + "public sealed partial class Samples : Page\n{\n    public Samples() => InitializeComponent();\n"
     + "\n".join(b for b in code if b not in whole) + "}\n")
save("Window/Samples.xaml", """<Page x:Class="PageCode.Samples"
    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
    xmlns:local="using:PageCode">
<StackPanel>
""" + "\n".join(blocks("05-winui.md", "xml")) + "</StackPanel>\n</Page>\n")

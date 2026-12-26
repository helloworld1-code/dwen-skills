"""Copies the Swift out of the guide's pages, so that the check can build and run it. Usage: collect.py <empty folder>"""
import re
import sys
from pathlib import Path

pages = Path(__file__).resolve().parents[3] / "guides" / "macos"
out = Path(sys.argv[1])


def blocks(page, language):
    found = re.findall(rf"^```{language}\n(.*?)^```", (pages / page).read_text(encoding="utf-8"), re.S | re.M)
    assert found, f"{page} has no {language}"
    print(page, len(found), language, "pieces")
    return found


def save(name, text):
    target = out / name
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(text, encoding="utf-8")


# Page 1: the first window.
package, app = blocks("01-setup.md", "swift")
save("HelloMac/Package.swift", package)
save("HelloMac/Sources/HelloMac/HelloMacApp.swift", app)

# Page 2: a whole file, and what it should print.
save("basics.swift", blocks("02-swift.md", "swift")[0])
save("basics.txt", blocks("02-swift.md", "text")[0])

# Page 5: whole types. The one with Liquid Glass needs a newer SDK, so it goes in a file of its own.
views = blocks("05-swiftui.md", "swift")
newer = [b for b in views if "glassEffect" in b]
save("Views.swift", "import SwiftUI\n" + "\n".join(b for b in views if b not in newer))
save("Newer.swift", "import SwiftUI\n" + "\n".join(newer))

# Page 6: one view, two whole files, and SwiftData, which needs Xcode.
setting, notes, book, scene, load = blocks("06-data.md", "swift")
save("Setting.swift", "import SwiftUI\n" + setting)
save("notes.swift", notes)
save("notes.txt", blocks("06-data.md", "text")[0])
save("Book.swift", book + "\nstruct BookApp: App {\n    var body: some Scene {\n" + scene + "    }\n}\n")
save("load.swift", load)

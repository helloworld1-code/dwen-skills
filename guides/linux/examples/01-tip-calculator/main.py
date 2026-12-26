"""The window of the tip calculator."""
import locale
import sys
from decimal import Decimal

import gi

gi.require_version("Gtk", "4.0")
gi.require_version("Adw", "1")
from gi.repository import Adw, Gtk  # noqa: E402  (the versions must be chosen first)

from tip import Tip, parse_bill, show_money  # noqa: E402

PROBLEM = "Type a bill such as 850 or 99{}50."


class TipWindow(Adw.ApplicationWindow):
    def __init__(self, app):
        super().__init__(application=app, title="Tip calculator", default_width=400, default_height=460)
        self.point = locale.localeconv()["decimal_point"]  # A dot or a comma, as in your region.

        self.bill = Adw.EntryRow(title="Bill", input_purpose=Gtk.InputPurpose.NUMBER)
        self.bill.connect("changed", self.show_result)

        self.message = Gtk.Label(label=PROBLEM.format(self.point), xalign=0, wrap=True, visible=False)
        self.message.add_css_class("error")

        # Buttons in one group: choosing one switches the others off.
        self.choices = {}
        choices = Gtk.Box(spacing=18)
        for percent in (10, 15, 20):
            button = Gtk.CheckButton(label=f"{percent}%", group=next(iter(self.choices.values()), None))
            self.choices[percent] = button
            choices.append(button)
        self.choices[10].set_active(True)
        for button in self.choices.values():
            button.connect("toggled", self.show_result)

        self.tip = Adw.ActionRow(title="Tip")
        self.total = Adw.ActionRow(title="Total")
        for row in (self.tip, self.total):
            row.add_css_class("property")  # Makes the value stand out more than its name.

        page = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=18)
        for side in ("top", "bottom", "start", "end"):
            page.set_property(f"margin-{side}", 18)
        for part in (group(self.bill), self.message, choices, group(self.tip, self.total)):
            page.append(part)

        view = Adw.ToolbarView(content=Gtk.ScrolledWindow(child=Adw.Clamp(child=page)))
        view.add_top_bar(Adw.HeaderBar())
        self.set_content(view)
        self.show_result()

    def show_result(self, *_):
        text = self.bill.get_text()
        bill = parse_bill(text, self.point)
        percent = next((percent for percent, button in self.choices.items() if button.get_active()), None)
        if percent is None:
            return  # GTK switches the old button off first. The new one then sends its own signal.
        tip = Tip(bill or Decimal(0), percent)
        self.tip.set_subtitle(show_money(tip.amount, self.point))
        self.total.set_subtitle(show_money(tip.total, self.point))

        wrong = bill is None and text.strip() != ""
        if wrong and not self.message.get_visible():
            # From the window, because GTK can drop a message from a label that was hidden until now.
            self.announce(self.message.get_label(), Gtk.AccessibleAnnouncementPriority.MEDIUM)
        self.message.set_visible(wrong)


def group(*rows):
    box = Adw.PreferencesGroup()
    for row in rows:
        box.add(row)
    return box


def activate(app):
    window = app.get_active_window() or TipWindow(app)
    window.present()


if __name__ == "__main__":
    app = Adw.Application(application_id="com.example.TipCalculator")
    app.connect("activate", activate)
    sys.exit(app.run(sys.argv))

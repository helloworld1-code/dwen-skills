"""The rules of the calculator. There is no window code here, so it is easy to test."""
from dataclasses import dataclass
from decimal import ROUND_HALF_UP, Decimal


@dataclass(frozen=True)
class Tip:
    bill: Decimal
    percent: int

    @property
    def amount(self):
        return (self.bill * self.percent / 100).quantize(Decimal("0.01"), ROUND_HALF_UP)

    @property
    def total(self):
        return self.bill + self.amount


def parse_bill(text, point="."):
    """Turn typed text into an amount of money. Return None if it is not one."""
    whole, _, decimals = text.strip().partition(point)
    if not 1 <= len(whole) <= 9 or len(decimals) > 2:
        return None
    # isdecimal also accepts the digits of other scripts, such as Arabic.
    if not (whole + decimals).isdecimal():
        return None
    return Decimal(f"{whole}.{decimals or 0}")


def show_money(amount, point="."):
    return f"{amount:.2f}".replace(".", point)

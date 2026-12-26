import unittest
from decimal import Decimal

from tip import Tip, parse_bill, show_money


class TipTests(unittest.TestCase):
    def test_adds_ten_percent(self):
        tip = Tip(Decimal("850"), 10)
        self.assertEqual(tip.amount, Decimal("85.00"))
        self.assertEqual(tip.total, Decimal("935.00"))

    def test_rounds_to_two_decimals(self):
        self.assertEqual(Tip(Decimal("9.99"), 15).amount, Decimal("1.50"))
        self.assertEqual(Tip(Decimal("0.25"), 10).amount, Decimal("0.03"))

    def test_reads_and_writes_money_the_local_way(self):
        self.assertEqual(parse_bill(" 99.50 "), Decimal("99.5"))
        self.assertEqual(parse_bill("99,5", point=","), Decimal("99.5"))
        self.assertEqual(parse_bill("\u0668\u0665\u0660"), Decimal("850"))  # 850 in Arabic digits
        self.assertEqual(show_money(Decimal("935"), point=","), "935,00")

    def test_rejects_bad_input(self):
        for text in ["", "abc", "-5", "1.2.3", "1.2.", "1,000", "1.234", ".5", "1234567890"]:
            with self.subTest(text):
                self.assertIsNone(parse_bill(text))


if __name__ == "__main__":
    unittest.main()

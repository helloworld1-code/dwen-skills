package com.example.tipcalculator

import java.math.BigDecimal
import java.math.RoundingMode
import java.text.DecimalFormatSymbols
import java.util.Locale

/** The rules of the calculator. There is no screen code here, so it is easy to test. */
data class Tip(val bill: BigDecimal, val percent: Int) {
    val amount: BigDecimal =
        bill.multiply(percent.toBigDecimal()).divide(BigDecimal(100), 2, RoundingMode.HALF_UP)

    val total: BigDecimal = bill + amount
}

private val money = Regex("""[0-9]{1,9}(\.[0-9]{1,2})?""")

/** Turns typed text into an amount of money. Returns null if it is not one. */
fun parseBill(text: String, locale: Locale): BigDecimal? {
    val separator = DecimalFormatSymbols.getInstance(locale).decimalSeparator
    val plain = text.trim().map { char ->
        when {
            char == separator -> '.'
            char == '.' -> return null // A dot that is not the decimal sign here, such as 1.234 in German.
            char.isDigit() -> char.digitToInt().digitToChar() // Also reads digits such as Arabic ones.
            else -> char
        }
    }.joinToString("")

    return if (money.matches(plain)) plain.toBigDecimal() else null
}

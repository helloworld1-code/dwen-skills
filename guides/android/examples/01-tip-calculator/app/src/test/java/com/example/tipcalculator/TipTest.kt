package com.example.tipcalculator

import java.math.BigDecimal
import java.util.Locale
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class TipTest {
    @Test
    fun addsTenPercent() {
        val tip = Tip(BigDecimal(850), 10)
        assertEquals(BigDecimal("85.00"), tip.amount)
        assertEquals(BigDecimal("935.00"), tip.total)
    }

    @Test
    fun roundsToTwoDecimals() {
        assertEquals(BigDecimal("1.51"), Tip(BigDecimal("10.05"), 15).amount)
    }

    @Test
    fun readsDecimalsTheLocalWay() {
        assertEquals(BigDecimal("99.50"), parseBill("99.50", Locale.US))
        assertEquals(BigDecimal("99.50"), parseBill("99,50", Locale.GERMANY))
        assertEquals(BigDecimal("99.50"), parseBill("٩٩٫٥٠", Locale.forLanguageTag("ar-EG-u-nu-arab")))
    }

    @Test
    fun rejectsBadInput() {
        listOf("", "abc", "-5", "1.2.3", "1.234", ".", "12abc", "1234567890").forEach { text ->
            assertNull("Should reject: $text", parseBill(text, Locale.US))
        }
        assertNull(parseBill("1.23", Locale.GERMANY))
    }
}

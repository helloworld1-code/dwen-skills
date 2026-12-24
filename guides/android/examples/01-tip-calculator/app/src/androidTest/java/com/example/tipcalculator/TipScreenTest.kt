package com.example.tipcalculator

import android.graphics.Bitmap
import android.os.Build
import androidx.compose.ui.test.assertIsDisplayed
import androidx.compose.ui.test.junit4.accessibility.enableAccessibilityChecks
import androidx.compose.ui.test.junit4.v2.createAndroidComposeRule
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.onRoot
import androidx.compose.ui.test.performClick
import androidx.compose.ui.test.performScrollTo
import androidx.compose.ui.test.performTextInput
import androidx.compose.ui.test.tryPerformAccessibilityChecks
import androidx.test.platform.app.InstrumentationRegistry
import java.io.File
import org.junit.Before
import org.junit.Rule
import org.junit.Test

/** Uses the real screen on a phone or emulator, the way a person would. */
class TipScreenTest {
    @get:Rule
    val screen = createAndroidComposeRule<MainActivity>()

    @Before
    fun checkAccessibilityToo() {
        // These checks need Android 14 or newer.
        if (Build.VERSION.SDK_INT >= 34) screen.enableAccessibilityChecks()
    }

    private fun see(text: String) =
        screen.onNodeWithText(text, substring = true).performScrollTo().assertIsDisplayed()

    @Test
    fun showsTipAndTotal() {
        screen.onNodeWithText("Bill").performTextInput("850")
        see("85.00")
        see("935.00")
        keepPicture("tip-calculator")

        screen.onNodeWithText("20%").performClick()
        see("170.00")
        see("1,020.00")
    }

    @Test
    fun explainsBadInput() {
        screen.onNodeWithText("Bill").performTextInput("1.2.3")
        see("Enter an amount such as 850 or 99.50.")
        if (Build.VERSION.SDK_INT >= 34) screen.onRoot().tryPerformAccessibilityChecks()
        keepPicture("tip-calculator-error")
    }

    @Test
    fun keepsTheBillWhenTheScreenIsMadeAgain() {
        screen.onNodeWithText("Bill").performTextInput("850")
        screen.activityRule.scenario.recreate()
        see("935.00")
    }
}

/** Saves a picture of the whole screen. The check on GitHub collects these files. */
fun keepPicture(name: String) {
    val instrumentation = InstrumentationRegistry.getInstrumentation()
    instrumentation.waitForIdleSync()
    val folder = InstrumentationRegistry.getArguments().getString("additionalTestOutputDir") ?: return
    File(folder, "$name.png").outputStream().use { file ->
        instrumentation.uiAutomation.takeScreenshot().compress(Bitmap.CompressFormat.PNG, 100, file)
    }
}

package com.example.tasklist

import android.graphics.Bitmap
import android.os.Build
import androidx.compose.ui.test.ExperimentalTestApi
import androidx.compose.ui.test.assertIsOff
import androidx.compose.ui.test.assertIsOn
import androidx.compose.ui.test.hasText
import androidx.compose.ui.test.isToggleable
import androidx.compose.ui.test.junit4.accessibility.enableAccessibilityChecks
import androidx.compose.ui.test.junit4.v2.createAndroidComposeRule
import androidx.compose.ui.test.onNodeWithContentDescription
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.performClick
import androidx.compose.ui.test.performImeAction
import androidx.compose.ui.test.performTextInput
import androidx.test.platform.app.InstrumentationRegistry
import java.io.File
import org.junit.Before
import org.junit.Rule
import org.junit.Test

/** Uses the real screen and the real database on a phone or emulator. */
@OptIn(ExperimentalTestApi::class)
class TaskScreenTest {
    @get:Rule
    val screen = createAndroidComposeRule<MainActivity>()

    @Before
    fun checkAccessibilityToo() {
        // These checks need Android 14 or newer.
        if (Build.VERSION.SDK_INT >= 34) screen.enableAccessibilityChecks()
    }

    private fun waitFor(text: String) = screen.waitUntilAtLeastOneExists(hasText(text), 10_000)

    /** The text stays in the box until the task is saved. So wait until only the list shows it. */
    private fun waitUntilSaved(title: String) {
        screen.waitUntilExactlyOneExists(hasText(title) and isToggleable(), 10_000)
        screen.waitUntilExactlyOneExists(hasText(title), 10_000)
    }

    @Test
    fun addsTicksKeepsAndDeletes() {
        waitFor("No tasks yet.")
        screen.onNodeWithText("Add task").performClick()
        waitFor("Write a task first.")

        screen.onNodeWithText("New task").performTextInput("Buy rice")
        screen.onNodeWithText("Add task").performClick()
        waitUntilSaved("Buy rice")
        screen.onNodeWithText("New task").performTextInput("Call home")
        screen.onNodeWithText("Call home").performImeAction()
        waitUntilSaved("Call home")
        waitFor("2 left to do")

        screen.onNodeWithText("Buy rice").performClick()
        waitFor("1 left to do")
        screen.onNodeWithText("Buy rice").assertIsOn()
        screen.onNodeWithText("Call home").assertIsOff()
        keepPicture("task-list")

        // The same thing happens when the phone is turned.
        screen.activityRule.scenario.recreate()
        waitFor("1 left to do")
        screen.onNodeWithText("Buy rice").assertIsOn()

        screen.onNodeWithContentDescription("Delete Buy rice").performClick()
        screen.onNodeWithContentDescription("Delete Call home").performClick()
        waitFor("No tasks yet.")
        waitFor("0 left to do")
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

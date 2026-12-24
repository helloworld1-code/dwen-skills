package com.example.tasklist

import android.content.Context
import androidx.room.Room
import androidx.test.platform.app.InstrumentationRegistry
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.runBlocking
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Test

/** Uses a real database file, separate from the one in the app. */
class TaskDatabaseTest {
    private val context: Context = InstrumentationRegistry.getInstrumentation().targetContext

    private fun open() = Room.databaseBuilder(context, TaskDatabase::class.java, "test.db").build()

    @After
    fun cleanUp() {
        context.deleteDatabase("test.db")
    }

    @Test
    fun keepsTasksAfterTheFileIsClosed() = runBlocking {
        val title = "It's 50% done'); DROP TABLE tasks;--"
        val first = open()
        first.tasks().add(Task(title = title))
        first.tasks().setDone(1, true)
        first.close()

        val second = open()
        assertEquals(listOf(Task(1, title, true)), second.tasks().watchAll().first())
        second.close()
    }
}

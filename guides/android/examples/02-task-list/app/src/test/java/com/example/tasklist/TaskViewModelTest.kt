package com.example.tasklist

import android.database.sqlite.SQLiteException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.test.UnconfinedTestDispatcher
import kotlinx.coroutines.test.resetMain
import kotlinx.coroutines.test.runTest
import kotlinx.coroutines.test.setMain
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test

/** A pretend database that keeps its rows in memory. */
private class FakeTaskDao(var broken: Boolean = false) : TaskDao {
    private val rows = MutableStateFlow(emptyList<Task>())
    override fun watchAll(): Flow<List<Task>> = rows
    override suspend fun add(task: Task) {
        if (broken) throw SQLiteException()
        rows.value += task.copy(id = rows.value.size + 1L)
    }
    override suspend fun setDone(id: Long, done: Boolean) {
        rows.value = rows.value.map { if (it.id == id) it.copy(done = done) else it }
    }
    override suspend fun delete(id: Long) {
        rows.value = rows.value.filter { it.id != id }
    }
}

@OptIn(ExperimentalCoroutinesApi::class)
class TaskViewModelTest {
    private val dao = FakeTaskDao()

    @Before
    fun setUp() = Dispatchers.setMain(UnconfinedTestDispatcher())

    @After
    fun tearDown() = Dispatchers.resetMain()

    @Test
    fun savesATrimmedTitle() = runTest {
        var saved = false
        TaskViewModel(dao).add("  Buy rice ") { saved = true }
        assertTrue(saved)
        assertEquals("Buy rice", dao.watchAll().first().single().title)
    }

    @Test
    fun explainsAnEmptyTitle() = runTest {
        val viewModel = TaskViewModel(dao)
        viewModel.add("   ") {}
        assertEquals(R.string.error_empty, viewModel.message.value)

        viewModel.add("Buy rice") {}
        assertNull(viewModel.message.value)
    }

    @Test
    fun keepsTheTextWhenSavingFails() = runTest {
        dao.broken = true
        var saved = false
        val viewModel = TaskViewModel(dao)
        viewModel.add("Buy rice") { saved = true }
        assertFalse(saved)
        assertEquals(R.string.error_save, viewModel.message.value)
    }
}

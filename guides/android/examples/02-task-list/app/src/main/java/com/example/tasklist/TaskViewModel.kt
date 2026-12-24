package com.example.tasklist

import android.database.sqlite.SQLiteException
import androidx.annotation.StringRes
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider.AndroidViewModelFactory.Companion.APPLICATION_KEY
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.initializer
import androidx.lifecycle.viewmodel.viewModelFactory
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.launch

/** Holds the screen's data, and stays alive when the phone is turned. */
class TaskViewModel(private val dao: TaskDao) : ViewModel() {
    /** Null until the first list arrives, so the screen does not say "No tasks yet" too early. */
    val tasks: StateFlow<List<Task>?> =
        dao.watchAll().stateIn(viewModelScope, SharingStarted.WhileSubscribed(5_000), null)

    private val _message = MutableStateFlow<Int?>(null)
    @get:StringRes
    val message: StateFlow<Int?> = _message.asStateFlow()

    /** Calls [onSaved] only when the task is safely stored. */
    fun add(text: String, onSaved: () -> Unit) {
        val title = text.trim()
        when (findProblem(title)) {
            TitleProblem.EMPTY -> _message.value = R.string.error_empty
            TitleProblem.TOO_LONG -> _message.value = R.string.error_long
            null -> save {
                dao.add(Task(title = title))
                onSaved()
            }
        }
    }

    fun setDone(task: Task, done: Boolean) = save { dao.setDone(task.id, done) }

    fun delete(task: Task) = save { dao.delete(task.id) }

    private fun save(change: suspend () -> Unit) {
        viewModelScope.launch {
            _message.value = try {
                change()
                null
            } catch (_: SQLiteException) {
                R.string.error_save
            }
        }
    }

    companion object {
        /** Tells Android how to make this class, because it needs the database. */
        val Factory = viewModelFactory {
            initializer {
                val app = checkNotNull(this[APPLICATION_KEY])
                TaskViewModel(TaskDatabase.get(app).tasks())
            }
        }
    }
}

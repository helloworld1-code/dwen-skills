package com.example.tasklist

import android.content.Context
import androidx.room3.Dao
import androidx.room3.Database
import androidx.room3.Entity
import androidx.room3.Insert
import androidx.room3.PrimaryKey
import androidx.room3.Query
import androidx.room3.Room
import androidx.room3.RoomDatabase
import androidx.sqlite.driver.AndroidSQLiteDriver
import kotlinx.coroutines.flow.Flow

/** One row in the `tasks` table. */
@Entity(tableName = "tasks")
data class Task(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val title: String,
    val done: Boolean = false,
)

/** Every question the app asks the database. Room checks the SQL when you build. */
@Dao
interface TaskDao {
    /** Sends a new list each time the table changes. */
    @Query("SELECT * FROM tasks ORDER BY id")
    fun watchAll(): Flow<List<Task>>

    @Insert
    suspend fun add(task: Task)

    // The names after the colons keep values separate from the SQL, so typed text can never run as a command.
    @Query("UPDATE tasks SET done = :done WHERE id = :id")
    suspend fun setDone(id: Long, done: Boolean)

    @Query("DELETE FROM tasks WHERE id = :id")
    suspend fun delete(id: Long)
}

@Database(entities = [Task::class], version = 1)
abstract class TaskDatabase : RoomDatabase() {
    abstract fun tasks(): TaskDao

    companion object {
        @Volatile private var shared: TaskDatabase? = null

        /** Opens the database once, and gives everyone the same one. */
        fun get(context: Context): TaskDatabase = shared ?: synchronized(this) {
            shared ?: open(context.applicationContext, "tasks.db").also { shared = it }
        }

        fun open(context: Context, fileName: String): TaskDatabase =
            Room.databaseBuilder<TaskDatabase>(context, fileName)
                .setDriver(AndroidSQLiteDriver())
                .build()
    }
}

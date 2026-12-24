package com.example.tasklist

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.Button
import androidx.compose.material3.Checkbox
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.pluralStringResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.LiveRegionMode
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.liveRegion
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel

@Composable
fun TaskScreen(viewModel: TaskViewModel = viewModel(factory = TaskViewModel.Factory)) {
    val tasks by viewModel.tasks.collectAsStateWithLifecycle()
    val message by viewModel.message.collectAsStateWithLifecycle()
    var text by rememberSaveable { mutableStateOf("") }
    val add = { viewModel.add(text, onSaved = { text = "" }) }

    Scaffold { innerPadding ->
        Column(
            modifier = Modifier.padding(innerPadding).imePadding().padding(20.dp).fillMaxSize(),
            verticalArrangement = Arrangement.spacedBy(12.dp),
        ) {
            Text(
                text = stringResource(R.string.app_name),
                style = MaterialTheme.typography.headlineMedium,
                modifier = Modifier.semantics { heading() },
            )

            OutlinedTextField(
                value = text,
                onValueChange = { text = it },
                label = { Text(stringResource(R.string.new_task)) },
                singleLine = true,
                keyboardOptions = KeyboardOptions(
                    capitalization = KeyboardCapitalization.Sentences,
                    imeAction = ImeAction.Done,
                ),
                keyboardActions = KeyboardActions(onDone = { add() }),
                modifier = Modifier.fillMaxWidth(),
            )
            Button(onClick = add, modifier = Modifier.fillMaxWidth()) {
                Text(stringResource(R.string.add_task))
            }

            message?.let {
                Text(
                    text = stringResource(it),
                    color = MaterialTheme.colorScheme.error,
                    // Screen readers read this out as soon as it appears.
                    modifier = Modifier.semantics { liveRegion = LiveRegionMode.Polite },
                )
            }

            tasks?.let { list ->
                LazyColumn(Modifier.weight(1f)) {
                    if (list.isEmpty()) {
                        item { Text(stringResource(R.string.no_tasks)) }
                    }
                    items(list, key = { it.id }) { task ->
                        TaskRow(
                            task = task,
                            onDoneChange = { viewModel.setDone(task, it) },
                            onDelete = { viewModel.delete(task) },
                        )
                        HorizontalDivider()
                    }
                }
                val left = list.count { !it.done }
                Text(pluralStringResource(R.plurals.left_to_do, left, left))
            }
        }
    }
}

@Composable
private fun TaskRow(task: Task, onDoneChange: (Boolean) -> Unit, onDelete: () -> Unit) {
    val deleteLabel = stringResource(R.string.delete_task, task.title)
    Row(verticalAlignment = Alignment.CenterVertically) {
        Row(
            modifier = Modifier
                .weight(1f)
                .heightIn(min = 56.dp)
                // The whole row is the checkbox, so it is easy to tap.
                .toggleable(value = task.done, role = Role.Checkbox, onValueChange = onDoneChange),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp),
        ) {
            Checkbox(checked = task.done, onCheckedChange = null)
            Text(
                text = task.title,
                textDecoration = if (task.done) TextDecoration.LineThrough else null,
            )
        }
        TextButton(
            onClick = onDelete,
            modifier = Modifier.semantics { contentDescription = deleteLabel },
        ) {
            Text(stringResource(R.string.delete), color = MaterialTheme.colorScheme.error)
        }
    }
}

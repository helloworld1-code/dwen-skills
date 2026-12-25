import { useSQLiteContext, type SQLiteDatabase } from 'expo-sqlite';
import { useCallback, useEffect, useRef, useState } from 'react';
import { AccessibilityInfo, FlatList, KeyboardAvoidingView, Platform, Pressable, StyleSheet, Text, TextInput, type TextInputInstance, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { checkTitle, leftToDo, type Task } from './taskRules';
import { addTask, deleteTask, listTasks, setDone } from './taskStore';

export function TaskScreen() {
  const db = useSQLiteContext();
  const [tasks, setTasks] = useState<Task[]>([]);
  // The box keeps its own text. Passing `value` back to it can lose letters when someone types fast on a slow phone.
  const box = useRef<TextInputInstance>(null);
  const typed = useRef('');
  const [message, setMessage] = useState('');

  const reload = useCallback(async () => {
    try {
      setTasks(await listTasks(db));
    } catch {
      setMessage('Could not load your tasks. Close the app and open it again.');
    }
  }, [db]);

  useEffect(() => {
    void reload();
  }, [reload]);

  // VoiceOver does not read new text by itself, so ask it to.
  useEffect(() => {
    if (message !== '') AccessibilityInfo.announceForAccessibility(message);
  }, [message]);

  /** Saves a change, then reads the list again so the screen matches the database. */
  async function save(change: (db: SQLiteDatabase) => Promise<void>) {
    try {
      await change(db);
      setMessage('');
      await reload();
      return true;
    } catch {
      setMessage('Could not save. Try again.');
      return false;
    }
  }

  async function add(title: string) {
    const checked = checkTitle(title);
    if ('error' in checked) {
      setMessage(checked.error);
      return;
    }
    if (await save((db) => addTask(db, checked.title))) {
      typed.current = '';
      box.current?.clear();
    }
  }

  return (
    <SafeAreaView style={styles.screen}>
      <KeyboardAvoidingView style={styles.content} behavior={Platform.OS === 'ios' ? 'padding' : undefined}>
        <Text accessibilityRole="header" style={styles.heading}>Task list</Text>

        <TextInput
          accessibilityLabel="New task"
          onChangeText={(text) => { typed.current = text; }}
          onSubmitEditing={(event) => add(event.nativeEvent.text)}
          placeholder="New task"
          placeholderTextColor="#5b6470"
          ref={box}
          returnKeyType="done"
          style={styles.input}
        />
        <Pressable accessibilityRole="button" onPress={() => add(typed.current)} style={styles.addButton}>
          <Text style={styles.addText}>Add task</Text>
        </Pressable>

        {message !== '' && <Text accessibilityRole="alert" style={styles.message}>{message}</Text>}

        <FlatList
          data={tasks}
          keyboardShouldPersistTaps="handled"
          keyExtractor={(task) => String(task.id)}
          ListEmptyComponent={<Text style={styles.empty}>No tasks yet.</Text>}
          renderItem={({ item }) => (
            <View style={styles.row}>
              <Pressable
                accessibilityLabel={item.title}
                accessibilityRole="checkbox"
                accessibilityState={{ checked: item.done }}
                aria-checked={item.done}
                onPress={() => save((db) => setDone(db, item.id, !item.done))}
                style={styles.task}
              >
                <View style={[styles.box, item.done && styles.boxDone]}>{item.done && <View style={styles.tick} />}</View>
                <Text style={[styles.title, item.done && styles.titleDone]}>{item.title}</Text>
              </Pressable>
              <Pressable
                accessibilityLabel={`Delete ${item.title}`}
                accessibilityRole="button"
                onPress={() => save((db) => deleteTask(db, item.id))}
                style={styles.delete}
              >
                <Text style={styles.deleteText}>Delete</Text>
              </Pressable>
            </View>
          )}
        />

        <Text style={styles.count}>{leftToDo(tasks)}</Text>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: '#ffffff' },
  content: { flex: 1, width: '100%', maxWidth: 560, alignSelf: 'center', padding: 20, gap: 12 },
  heading: { color: '#14181f', fontSize: 30, fontWeight: '700' },
  input: { minHeight: 48, borderColor: '#6b7480', borderRadius: 10, borderWidth: 1, color: '#14181f', fontSize: 17, paddingHorizontal: 14 },
  addButton: { minHeight: 48, alignItems: 'center', backgroundColor: '#1d4ed8', borderRadius: 10, justifyContent: 'center' },
  addText: { color: '#ffffff', fontSize: 17, fontWeight: '600' },
  message: { color: '#b42318', fontSize: 16 },
  empty: { color: '#4a5360', fontSize: 16, paddingVertical: 16 },
  row: { alignItems: 'center', borderBottomColor: '#e2e6eb', borderBottomWidth: 1, flexDirection: 'row' },
  task: { alignItems: 'center', flex: 1, flexDirection: 'row', gap: 12, minHeight: 52, paddingVertical: 8 },
  box: { alignItems: 'center', borderColor: '#4a5360', borderRadius: 6, borderWidth: 2, height: 24, width: 24 },
  boxDone: { backgroundColor: '#1d4ed8', borderColor: '#1d4ed8' },
  tick: { borderBottomWidth: 3, borderColor: '#ffffff', borderRightWidth: 3, height: 14, marginTop: 1, transform: [{ rotate: '45deg' }], width: 7 },
  title: { color: '#14181f', flex: 1, fontSize: 17 },
  titleDone: { color: '#4a5360', textDecorationLine: 'line-through' },
  delete: { justifyContent: 'center', minHeight: 48, paddingHorizontal: 12 },
  deleteText: { color: '#b42318', fontSize: 16 },
  count: { color: '#4a5360', fontSize: 16 },
});

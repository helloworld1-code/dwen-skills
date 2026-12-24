import { SQLiteProvider } from 'expo-sqlite';
import { StatusBar } from 'expo-status-bar';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { setUpDatabase } from './src/taskStore';
import { TaskScreen } from './src/TaskScreen';

export default function App() {
  return (
    <SafeAreaProvider>
      <SQLiteProvider databaseName="tasks.db" onInit={setUpDatabase}>
        <TaskScreen />
      </SQLiteProvider>
      <StatusBar style="dark" />
    </SafeAreaProvider>
  );
}

import { fireEvent, render, screen } from '@testing-library/react-native';
import type { SQLiteDatabase } from 'expo-sqlite';
import { addTask, setUpDatabase } from '../src/taskStore';
import { TaskScreen } from '../src/TaskScreen';
import { fakeDatabase } from './fakeDatabase';

let mockDb: SQLiteDatabase;
jest.mock('expo-sqlite', () => ({ useSQLiteContext: () => mockDb }));

beforeEach(async () => {
  mockDb = fakeDatabase();
  await setUpDatabase(mockDb);
});

test('adds a task and clears the box', async () => {
  await render(<TaskScreen />);
  await fireEvent.changeText(screen.getByLabelText('New task'), 'Buy rice');
  await fireEvent.press(screen.getByRole('button', { name: 'Add task' }));

  expect(await screen.findByRole('checkbox', { name: 'Buy rice' })).toBeOnTheScreen();
  expect(screen.getByText('1 left to do')).toBeOnTheScreen();
  expect(screen.getByLabelText('New task').props.value).toBe('');
});

test('saves the whole title when Return comes right after fast typing', async () => {
  await render(<TaskScreen />);
  const box = screen.getByLabelText('New task');
  await fireEvent.changeText(box, 'B');
  await fireEvent(box, 'submitEditing', { nativeEvent: { text: 'Buy rice' } });

  expect(await screen.findByRole('checkbox', { name: 'Buy rice' })).toBeOnTheScreen();
});

test('explains an empty title', async () => {
  await render(<TaskScreen />);
  await fireEvent.press(screen.getByRole('button', { name: 'Add task' }));
  expect(await screen.findByText('Write a task first.')).toBeOnTheScreen();
});

test('ticks and deletes a saved task', async () => {
  await addTask(mockDb, 'Call home');
  await render(<TaskScreen />);

  await fireEvent.press(await screen.findByRole('checkbox', { name: 'Call home' }));
  expect(await screen.findByText('0 left to do')).toBeOnTheScreen();
  expect(screen.getByRole('checkbox', { name: 'Call home' })).toBeChecked();

  await fireEvent.press(screen.getByRole('button', { name: 'Delete Call home' }));
  expect(await screen.findByText('No tasks yet.')).toBeOnTheScreen();
});

test('keeps the typed text when saving fails', async () => {
  await render(<TaskScreen />);
  mockDb.runAsync = async () => { throw new Error('disk full'); };
  await fireEvent.changeText(screen.getByLabelText('New task'), 'Buy rice');
  await fireEvent.press(screen.getByRole('button', { name: 'Add task' }));

  expect(await screen.findByText('Could not save. Try again.')).toBeOnTheScreen();
  expect(screen.getByLabelText('New task').props.value).toBe('Buy rice');
});

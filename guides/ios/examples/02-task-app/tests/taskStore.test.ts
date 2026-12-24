import { addTask, deleteTask, listTasks, setDone, setUpDatabase } from '../src/taskStore';
import { fakeDatabase } from './fakeDatabase';

test('adds, ticks and deletes a task', async () => {
  const db = fakeDatabase();
  await setUpDatabase(db);
  await addTask(db, 'Buy rice');
  await addTask(db, 'Call home');

  await setDone(db, 1, true);
  expect(await listTasks(db)).toEqual([
    { id: 1, title: 'Buy rice', done: true },
    { id: 2, title: 'Call home', done: false },
  ]);

  await deleteTask(db, 1);
  expect(await listTasks(db)).toEqual([{ id: 2, title: 'Call home', done: false }]);
});

test('keeps tasks when set up runs again', async () => {
  const db = fakeDatabase();
  await setUpDatabase(db);
  await addTask(db, 'Buy rice');
  await setUpDatabase(db);
  expect(await listTasks(db)).toHaveLength(1);
});

test('stores SQL as plain text', async () => {
  const db = fakeDatabase();
  await setUpDatabase(db);
  await addTask(db, "'); DROP TABLE tasks; --");
  expect((await listTasks(db))[0]?.title).toBe("'); DROP TABLE tasks; --");
});

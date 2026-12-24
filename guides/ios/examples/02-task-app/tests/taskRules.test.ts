import { checkTitle, leftToDo } from '../src/taskRules';

test('trims a title', () => {
  expect(checkTitle('  Buy rice ')).toEqual({ title: 'Buy rice' });
});

test('rejects an empty title', () => {
  expect(checkTitle('   ')).toEqual({ error: 'Write a task first.' });
});

test('accepts 120 characters and rejects 121', () => {
  expect(checkTitle('a'.repeat(120))).toEqual({ title: 'a'.repeat(120) });
  expect(checkTitle('a'.repeat(121))).toHaveProperty('error');
});

test('counts only open tasks', () => {
  expect(leftToDo([{ id: 1, title: 'A', done: true }, { id: 2, title: 'B', done: false }])).toBe('1 left to do');
});

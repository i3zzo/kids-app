import { test } from 'node:test';
import assert from 'node:assert/strict';
import { toEgyptE164 } from './phone.ts';
import { ageLabel, ageParts, isValidDay, monthGrid, toDay } from './dates.ts';

test('accepts Egyptian mobile numbers in common formats', () => {
  assert.equal(toEgyptE164('010 0000 0001'), '+201000000001');
  assert.equal(toEgyptE164('1112345678'), '+201112345678');
  assert.equal(toEgyptE164('+20 12 1234 5678'), '+201212345678');
  assert.equal(toEgyptE164('0020 15 1234 5678'), '+201512345678');
  assert.equal(toEgyptE164('+20 010 1234 5678'), '+201012345678');
  assert.equal(toEgyptE164('٠١٠٠٠٠٠٠٠٠١'), '+201000000001');
});

test('rejects numbers that are not Egyptian mobiles', () => {
  assert.equal(toEgyptE164('02 2345 6789'), null); // Cairo landline
  assert.equal(toEgyptE164('013 1234 5678'), null); // no such mobile prefix
  assert.equal(toEgyptE164('010 0000 000'), null);
  assert.equal(toEgyptE164('010 0000 00012'), null);
  assert.equal(toEgyptE164('+96550000001'), null);
});

test('date helpers', () => {
  assert.equal(isValidDay('2026-02-30'), false);
  assert.equal(isValidDay('2026-02-28'), true);
  assert.deepEqual(ageParts('2025-08-21', new Date(2026, 10, 21)), { years: 1, months: 3 });
  assert.deepEqual(ageParts('2026-10-22', new Date(2026, 10, 21)), { years: 0, months: 0 });
  const grid = monthGrid(2026, 10); // November 2026
  assert.equal(grid.length, 42);
  assert.equal(grid[0].getDay(), 0); // starts on Sunday
  assert.equal(toDay(grid[0]), '2026-11-01');
});

test('age labels use the right Arabic plural', () => {
  const today = new Date(2026, 10, 21);
  assert.equal(ageLabel('2020-11-21', 'ar', today), '6 سنين');
  assert.equal(ageLabel('2024-09-21', 'ar', today), 'سنتين وشهرين');
  assert.equal(ageLabel('2025-10-21', 'ar', today), 'سنة وشهر');
  assert.equal(ageLabel('2026-11-10', 'ar', today), 'حديث الولادة');
  assert.equal(ageLabel('2025-08-21', 'en', today), '1 year 3 months');
});

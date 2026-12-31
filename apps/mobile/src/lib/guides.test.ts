import { test } from 'node:test';
import assert from 'node:assert/strict';
import { guideFits } from './guides.ts';

test('Egyptian families get Egyptian and general guides', () => {
  assert.equal(guideFits('egyptian', 'egyptian'), true);
  assert.equal(guideFits('all', 'egyptian'), true);
  assert.equal(guideFits('resident', 'egyptian'), false);
});

test('Arab and other residents get resident and general guides', () => {
  for (const n of ['arab', 'other'] as const) {
    assert.equal(guideFits('resident', n), true);
    assert.equal(guideFits('all', n), true);
    assert.equal(guideFits('egyptian', n), false);
  }
});

test('nationality not set: every guide shows', () => {
  assert.equal(guideFits('egyptian', null), true);
  assert.equal(guideFits('resident', undefined), true);
});

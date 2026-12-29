import { test } from 'node:test';
import assert from 'node:assert/strict';
import { formatPrice, mapLink, NEED_FILTERS, tagsForNeed } from './places.ts';

test('no published price shows nothing', () => {
  assert.equal(formatPrice({ price_min_egp: null, price_max_egp: null, price_unit: null }, 'en'), null);
});

test('a single price with a period', () => {
  assert.equal(formatPrice({ price_min_egp: 2400, price_max_egp: null, price_unit: 'year' }, 'en'), 'EGP 2,400 a year');
  assert.equal(formatPrice({ price_min_egp: '4.75', price_max_egp: null, price_unit: 'hour' }, 'en'), 'EGP 4.75 an hour');
});

test('a range, and a price whose period the source does not give', () => {
  assert.equal(formatPrice({ price_min_egp: 0.5, price_max_egp: 1, price_unit: null }, 'en'), 'EGP 0.5–1');
  assert.equal(formatPrice({ price_min_egp: 5, price_max_egp: 5, price_unit: 'entry' }, 'en'), 'EGP 5 entry');
});

test('Arabic uses ج.م', () => {
  assert.match(formatPrice({ price_min_egp: 14, price_max_egp: null, price_unit: 'entry' }, 'ar')!, /ج\.م للدخول$/);
});

test('map link falls back to a search for the name and area', () => {
  assert.equal(mapLink({ maps_url: 'https://maps.example/x', name_en: 'A', area_en: null }), 'https://maps.example/x');
  assert.equal(
    mapLink({ maps_url: null, name_en: 'KidZania Cairo', area_en: 'New Cairo' }),
    'https://www.google.com/maps/search/?api=1&query=KidZania%20Cairo%2C%20New%20Cairo%2C%20Cairo%2C%20Egypt',
  );
});

test('picking one need also finds places for all disabilities', () => {
  assert.deepEqual(tagsForNeed('autism'), ['autism', 'all_needs']);
  assert.deepEqual(tagsForNeed('wheelchair_access'), ['wheelchair_access']);
});

test("the catch-all tags aren't offered as filters", () => {
  assert.ok(!NEED_FILTERS.includes('all_needs'));
  assert.ok(!NEED_FILTERS.includes('general'));
  assert.ok(NEED_FILTERS.includes('down_syndrome'));
});

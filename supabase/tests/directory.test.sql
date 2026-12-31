-- Directory listings: every researched listing records its source, prices
-- can't be added without one, and nothing is marked as checked by the team.
begin;
create extension if not exists pgtap with schema extensions;
select plan(18);

-- Our own rows, so these checks don't depend on which listings are loaded.
insert into public.places (ref, category, name_ar, name_en, governorate, status, price_min_egp, price_unit, source_url, source_checked_on, special_needs_services, trending_until) values
  ('test-school-autism', 'school', 'مدرسة', 'Test Autism School', 'giza', 'published', 1250000, 'year', 'https://example.com', current_date, '{autism}', null),
  ('test-school-plain', 'school', 'مدرسة', 'Test School', 'south_cairo', 'published', null, null, 'https://example.com', current_date, '{}', current_date + 5),
  ('test-school-draft', 'school', 'مدرسة', 'Test Draft School', 'giza', 'draft', null, null, 'https://example.com', current_date, '{}', null);
insert into public.kids_events (ref, title_ar, title_en, starts_on, ends_on, governorate, source_url, source_checked_on, status)
values ('test-event', 'فعالية', 'Test event', current_date, current_date + 3, 'new_cairo', 'https://example.com', current_date, 'published');

select is((select count(*)::int from public.places where ref is not null and (source_url is null or source_checked_on is null)), 0,
  'every listing says where it came from and when');
select is((select count(*)::int from public.places where ref is not null and verified_on is not null), 0,
  'no listing is marked as confirmed by the team');
select ok((select count(*) from archive_kuwait.places) >= 270, 'the Kuwait listings are kept in the private archive');
select ok(not has_schema_privilege('anon', 'archive_kuwait', 'usage') and not has_schema_privilege('authenticated', 'archive_kuwait', 'usage'),
  'the app cannot reach the archive');
select is((select count(*)::int from public.places p join archive_kuwait.places a using (id)), 0, 'no Kuwait listing is left in the app');

select throws_ok($$ insert into public.places (category, name_ar, name_en, governorate, price_min_egp) values ('nursery', 'x', 'x', 'central_cairo', 100) $$,
  '23514', null, 'a price needs a source and a date');
select throws_ok($$ insert into public.places (category, name_ar, name_en, governorate, price_min_egp, price_max_egp, source_url, source_checked_on)
  values ('nursery', 'x', 'x', 'central_cairo', 100, 50, 'https://example.com', current_date) $$, '23514', null, 'a range cannot run backwards');
select throws_ok($$ insert into public.places (category, name_ar, name_en, governorate, source_url) values ('nursery', 'x', 'x', 'central_cairo', 'http://example.com') $$,
  '23514', null, 'sources must be https');

set local role anon;
select ok((select price_min_egp from public.places where ref = 'test-school-autism') = 1250000, 'visitors can read prices, seven figures included');
select is((select count(*)::int from public.places where ref like 'test-school-%' and governorate = 'giza'), 1, 'the area filter works and drafts stay hidden');
reset role;

-- Events and trending
insert into public.kids_events (title_ar, title_en, starts_on, ends_on, source_url, source_checked_on, status)
values ('مسودة', 'Draft event', current_date, current_date + 3, 'https://example.com', current_date, 'draft');
select throws_ok($$ insert into public.kids_events (title_ar, title_en, starts_on, ends_on, source_url, source_checked_on)
  values ('x', 'x', current_date, current_date, 'http://example.com', current_date) $$, '23514', null, 'event sources must be https');
select throws_ok($$ insert into public.kids_events (title_ar, title_en, starts_on, ends_on, source_url, source_checked_on)
  values ('x', 'x', current_date, current_date - 1, 'https://example.com', current_date) $$, '23514', null, 'an event cannot end before it starts');
set local role anon;
select ok((select count(*) from public.kids_events where ref = 'test-event') = 1, 'visitors can read published events');
select is((select count(*)::int from public.kids_events where title_en = 'Draft event'), 0, 'draft events are hidden');
select ok((select count(*) from public.places where trending_until >= current_date) >= 1, 'trending places are readable');
reset role;

-- Special needs
select throws_ok($$ insert into public.places (category, name_ar, name_en, governorate, special_needs_services, source_url)
  values ('therapy_centre', 'x', 'x', 'central_cairo', '{magic}', 'https://example.com') $$, '23514', null, 'only known special-needs tags are allowed');
select throws_ok($$ insert into public.places (category, name_ar, name_en, governorate, special_needs_services)
  values ('therapy_centre', 'x', 'x', 'central_cairo', '{autism}') $$, '23514', null, 'a special-needs tag needs a source');
set local role anon;
select ok((select count(*) from public.places where category = 'school' and special_needs_services && '{autism,all_needs}'
  and name_en = 'Test Autism School') = 1, 'the autism filter finds the autism school');
reset role;

select * from finish();
rollback;

-- The Greater Cairo listings: loaded once, sourced, in the seven areas, and
-- with none of the Kuwait rows left in the directory.
begin;
create extension if not exists pgtap with schema extensions;
select plan(12);

select is((select count(*)::int from public.places where source_checked_on = '2026-12-29'), 451, 'all the Cairo listings are loaded');
select is((select count(*)::int from public.places where ref is not null and (source_url is null or source_checked_on is null)), 0,
  'every listing says where it came from and when');
select is((select count(*)::int from public.places where ref is not null and verified_on is not null), 0,
  'no listing is marked as confirmed by the team');
select is((select count(distinct governorate)::int from public.places where status = 'published'), 7, 'all seven areas have listings');
select is((select count(*)::int from public.places where source_url like '%.kw/%' or phone like '+965%'), 0, 'no Kuwait listing is left');
select is((select count(distinct governorate)::int from public.places where category = 'school'), 7, 'schools in every area');
select is((select count(distinct governorate)::int from public.places where category = 'paediatrician'), 7, 'paediatricians in every area');
select is((select count(distinct governorate)::int from public.places where special_needs_services <> '{}'), 7, 'special-needs places in every area');

set local role anon;
select is((select price_min_egp::int from public.places where ref = 'activity-kidzania-cairo-new-cairo'), 670, 'visitors can read prices');
select is((select phone from public.places where ref = 'activity-kidzania-cairo-new-cairo'), '16593', 'five-digit hotlines are kept');
select ok((select count(*) from public.places where category = 'therapy_centre' and special_needs_services && '{autism,all_needs}'
  and name_en = 'The Egyptian Autistic Society') = 1, 'the autism filter finds the autism society');
select is((select count(*)::int from public.places where price_min_egp is not null and price_note_en is null), 0, 'every price has a note saying what it is');
reset role;

select * from finish();
rollback;

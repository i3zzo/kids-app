-- =============================================================================
-- Kuwait -> Greater Cairo, part 1: rules and structure
-- =============================================================================
-- Plain-language summary
--   * Sign-up: only Egyptian mobile numbers (+20 10/11/12/15 + 8 digits).
--   * Clock: reminders run on Cairo time. Unlike Kuwait, Egypt has daylight
--     saving (last Friday of April to last Thursday of October), so times are
--     always worked out with the named zone 'Africa/Cairo', never an offset.
--   * Directory and events: seven Greater Cairo zones instead of the six Kuwait
--     governorates; Egyptian phone numbers and 5-digit hotlines; prices in EGP.
--   * Children: nationality group is Egyptian / Arab / other.
--   * The disability card is Egypt's integrated services card, so the column no
--     longer carries the name of a Kuwaiti authority.
--
-- What happens to existing rows
--   * Kuwait places and events are COPIED to the private schema archive_kuwait
--     (not reachable from the app or the API) and then removed. To bring them
--     back, read them from there.
--   * No family data is deleted here. Kuwaiti and GCC children become "Arab".
--   * Existing accounts with Kuwaiti numbers keep working; only new sign-ups
--     are limited to Egyptian numbers.
--
-- Cost: constraint changes scan small content tables. Column renames only touch
-- the catalogue, and the existing indexes follow the renamed columns, so no
-- index is added or rebuilt.
-- Rollback: restore the database backup taken before this migration. Reversing
-- by hand means re-running the old constraints and copying the archive back.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Sign-up: Egyptian mobile numbers only
-- -----------------------------------------------------------------------------
create or replace function public.hook_before_user_created(event jsonb)
returns jsonb
language plpgsql stable set search_path = ''
as $$
declare
  phone text := coalesce(event -> 'user' ->> 'phone', '');
begin
  -- Phones arrive without the "+": 201XXXXXXXXX
  if phone !~ '^\+?201[0125][0-9]{8}$' then
    return jsonb_build_object('error', jsonb_build_object(
      'http_code', 400,
      'message', 'Only Egyptian mobile numbers can sign up.'));
  end if;
  return '{}'::jsonb;
end;
$$;

-- -----------------------------------------------------------------------------
-- 2. Reminders on Cairo time
-- -----------------------------------------------------------------------------
-- The bodies below are the current versions (performance and special-needs
-- migrations) with only the time zone, variable names and the
-- Arabic wording (now Egyptian Arabic) changed.
create or replace function public.cairo_now() returns timestamp
language sql stable set search_path = '' as $$ select (now() at time zone 'Africa/Cairo') $$;

-- Next occurrence of an event at or after `from_ts` (null if none).
-- Worked out on the Cairo wall clock, so "every month on the 31st at 4 pm"
-- stays at 4 pm Cairo time, and months without a 31st use their last day
-- (the app's calendar uses the same rule: src/lib/recurrence.ts).
create or replace function public.next_occurrence(
  starts_at timestamptz, rep text, until date, from_ts timestamptz)
returns timestamptz
language plpgsql immutable set search_path = ''
as $$
declare
  s timestamp := starts_at at time zone 'Africa/Cairo';
  f timestamp := from_ts at time zone 'Africa/Cairo';
  step interval;
  k bigint;
  occ timestamp;
begin
  if rep = 'none' then
    return case when starts_at >= from_ts then starts_at end;
  end if;
  if s >= f then
    occ := s;
  elsif rep = 'monthly' then
    k := (extract(year from age(f, s)) * 12 + extract(month from age(f, s)))::bigint;
    occ := s + make_interval(months => k::int);
    if occ < f then occ := s + make_interval(months => k::int + 1); end if;
  else
    step := case rep when 'daily' then interval '1 day' else interval '7 days' end;
    k := ceil(extract(epoch from (f - s)) / extract(epoch from step))::bigint;
    occ := s + step * k;
  end if;
  if until is not null and occ::date > until then
    return null;
  end if;
  return occ at time zone 'Africa/Cairo';
end;
$$;

create or replace function public.queue_due_reminders()
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  local_now timestamp := public.cairo_now();
  today date := local_now::date;
  n int := 0;
  added int;
begin
  -- Vaccines: N days before (default 3) and on the day, from 09:00 Cairo time.
  if local_now::time >= time '09:00' then
    insert into public.notification_log (user_id, kind, ref_id, occurrence, title, body, url, silent)
    select fm.user_id,
           case when cv.due_date = today then 'vaccine_today' else 'vaccine_soon' end,
           cv.id,
           cv.due_date::timestamptz,
           case when p.locale = 'en' then 'Vaccination reminder' else 'تذكير بميعاد تطعيم' end,
           case
             when cv.due_date = today and p.locale = 'en' then c.first_name || ' has a vaccination due today.'
             when cv.due_date = today then 'النهارده ميعاد تطعيم ' || c.first_name || '.'
             when p.locale = 'en' then c.first_name || ' has a vaccination in ' || (cv.due_date - today) || ' days.'
             when cv.due_date - today = 1 then 'بكرة ميعاد تطعيم ' || c.first_name || '.'
             when cv.due_date - today = 2 then 'بعد يومين ميعاد تطعيم ' || c.first_name || '.'
             else 'بعد ' || (cv.due_date - today) || case when cv.due_date - today <= 10 then ' أيام' else ' يوم' end || ' ميعاد تطعيم ' || c.first_name || '.'
           end,
           '/dose/' || cv.id,
           false
    from public.child_vaccinations cv
    join public.children c on c.id = cv.child_id
    join public.family_members fm on fm.family_id = cv.family_id
    join public.profiles p on p.id = fm.user_id
    left join public.notification_settings ns on ns.user_id = fm.user_id
    where cv.status = 'due'
      and coalesce(ns.vaccines, true)
      and (cv.due_date = today
           or cv.due_date = today + coalesce(ns.vaccine_days_before, 3))
      -- the setting is at most 14 days: this bound lets the database use an index
      and cv.due_date between today and today + 14
      and exists (select 1 from public.device_tokens d where d.user_id = fm.user_id)
    on conflict do nothing;
    get diagnostics added = row_count;
    n := n + added;
  end if;

  -- Events: when "remind N minutes before" has been reached.
  insert into public.notification_log (user_id, kind, ref_id, occurrence, title, body, url, silent)
  select fm.user_id, 'event', e.id, o.occ,
         e.title,
         case when p.locale = 'en'
              then 'Starts at ' || to_char(o.occ at time zone 'Africa/Cairo', 'HH24:MI')
                   || coalesce(' · ' || c.first_name, '')
              else 'هيبدأ الساعة ' || to_char(o.occ at time zone 'Africa/Cairo', 'HH24:MI')
                   || coalesce(' · ' || c.first_name, '')
         end,
         '/event/' || e.id,
         public.in_quiet_hours(coalesce(ns.quiet_start, time '22:00'), coalesce(ns.quiet_end, time '07:00'), local_now::time)
  from public.events e
  cross join lateral (
    -- look 10 minutes back too, so a reminder "at start" is not skipped when
    -- the 5-minute job runs just after the start time
    select public.next_occurrence(e.starts_at, e.repeat, e.repeat_until, now() - interval '10 minutes') as occ
  ) o
  left join public.children c on c.id = e.child_id
  join public.family_members fm on fm.family_id = e.family_id
  join public.profiles p on p.id = fm.user_id
  left join public.notification_settings ns on ns.user_id = fm.user_id
  where e.remind_minutes_before is not null
    and e.starts_at <= now() + interval '8 days'
    -- one-off events in the past can't need a reminder: skip them without
    -- working out their next date (repeating events still need the check)
    and (e.repeat <> 'none' or e.starts_at >= now() - interval '10 minutes')
    and o.occ is not null
    and o.occ - make_interval(mins => e.remind_minutes_before) <= now()
    and coalesce(ns.events, true)
    and exists (select 1 from public.device_tokens d where d.user_id = fm.user_id)
  on conflict do nothing;
  get diagnostics added = row_count;
  return n + added;
end;
$$;

create or replace function public.queue_supply_reminders()
returns int
language plpgsql security definer set search_path = ''
as $$
declare
  local_now timestamp := public.cairo_now();
  added int;
begin
  if local_now::time < time '18:00' then
    return 0;
  end if;
  -- Once a day: the 5-minute job calls this until midnight, but only the
  -- first call after 18:00 does the work.
  insert into public.job_runs (job, day) values ('supply_low', local_now::date) on conflict do nothing;
  if not found then
    return 0;
  end if;
  insert into public.notification_log (user_id, kind, ref_id, occurrence, title, body, url, silent)
  select fm.user_id, 'supply_low', c.id, local_now::date::timestamptz,
         case when p.locale = 'en' then 'Supplies running low' else 'حاجات قربت تخلص' end,
         case when p.locale = 'en'
              then c.first_name || ': ' || s.low || case when s.low = 1 then ' item is' else ' items are' end
                   || ' running low or finished.'
              else c.first_name || ': عدد الحاجات اللي قربت تخلص أو خلصت: ' || s.low || '.'
         end,
         '/supplies',
         public.in_quiet_hours(coalesce(ns.quiet_start, time '22:00'), coalesce(ns.quiet_end, time '07:00'), local_now::time)
  from (select child_id, family_id, count(*) as low
        from public.supply_items where is_low group by child_id, family_id) s
  join public.children c on c.id = s.child_id
  join public.family_members fm on fm.family_id = s.family_id
  join public.profiles p on p.id = fm.user_id
  left join public.notification_settings ns on ns.user_id = fm.user_id
  where coalesce(ns.supplies, true)
    and exists (select 1 from public.device_tokens d where d.user_id = fm.user_id)
  on conflict do nothing;
  get diagnostics added = row_count;
  return added;
end;
$$;

create or replace function public.my_children_tips()
returns table (child_id uuid, id uuid, section text, title_ar text, title_en text, body_ar text, body_en text)
language sql stable security invoker set search_path = ''
as $$
  select c.id, t.id, t.section, t.title_ar, t.title_en, t.body_ar, t.body_en
  from public.children c
  left join public.child_support s on s.child_id = c.id
  cross join lateral (
    select (extract(year from age((now() at time zone 'Africa/Cairo')::date, c.birth_date)) * 12
          + extract(month from age((now() at time zone 'Africa/Cairo')::date, c.birth_date)))::int as months
  ) a
  join public.tips t on t.status = 'published'
    and a.months between t.min_age_months and t.max_age_months
    and (t.only_gender is null or t.only_gender = c.gender)
    and (t.for_needs = '{}' or t.for_needs && coalesce(s.needs, '{}'))
  order by c.id, t.sort_order, t.id
$$;

drop function public.kuwait_now();

-- -----------------------------------------------------------------------------
-- 3. Keep a private copy of the Kuwait listings, then clear them
-- -----------------------------------------------------------------------------
create schema archive_kuwait;
revoke all on schema archive_kuwait from public;
create table archive_kuwait.places as select * from public.places;
create table archive_kuwait.kids_events as select * from public.kids_events;
delete from public.kids_events;
delete from public.places;
-- Offers were for shops in Kuwait: hidden, not deleted.
update public.offers set status = 'draft' where status <> 'draft';

-- -----------------------------------------------------------------------------
-- 4. Directory and events: zones, phones, prices
-- -----------------------------------------------------------------------------
-- The column keeps its name; the values are now city zones, because Cairo and
-- Giza governorates alone are too big to be a useful filter.
alter table public.places drop constraint places_governorate_check;
alter table public.places add constraint places_governorate_check check (governorate in
  ('central_cairo', 'east_cairo', 'new_cairo', 'south_cairo', 'north_cairo', 'giza', 'october_zayed'));
alter table public.kids_events drop constraint kids_events_governorate_check;
alter table public.kids_events add constraint kids_events_governorate_check check (governorate in
  ('central_cairo', 'east_cairo', 'new_cairo', 'south_cairo', 'north_cairo', 'giza', 'october_zayed'));

-- Landlines and mobiles as +20..., or a 5-digit hotline such as 19xxx.
alter table public.places drop constraint places_phone_check;
alter table public.places add constraint places_phone_check check (phone ~ '^(\+20[0-9]{8,10}|1[0-9]{4})$');
alter table public.places drop constraint places_whatsapp_check;
alter table public.places add constraint places_whatsapp_check check (whatsapp ~ '^\+201[0125][0-9]{8}$');

-- Prices in Egyptian pounds. numeric(9,3) stopped at 999,999; school fees get close.
alter table public.places rename column price_min_kwd to price_min_egp;
alter table public.places rename column price_max_kwd to price_max_egp;
alter table public.places alter column price_min_egp type numeric(12,2), alter column price_max_egp type numeric(12,2);
alter table public.kids_events rename column price_min_kwd to price_min_egp;
alter table public.kids_events rename column price_max_kwd to price_max_egp;
alter table public.kids_events alter column price_min_egp type numeric(12,2), alter column price_max_egp type numeric(12,2);

-- -----------------------------------------------------------------------------
-- 5. Children: nationality group and disability card
-- -----------------------------------------------------------------------------
alter table public.children drop constraint children_nationality_group_check;
update public.children set nationality_group = 'arab' where nationality_group in ('kuwaiti', 'gcc');
alter table public.children add constraint children_nationality_group_check
  check (nationality_group in ('egyptian', 'arab', 'other'));

alter table public.child_support rename column has_pada_card to has_disability_card;
-- Same function, with the parameter renamed (that needs a drop first).
drop function public.save_child_support(uuid, text[], text, boolean);
create or replace function public.save_child_support(p_child uuid, p_needs text[], p_notes text, p_has_disability_card boolean)
returns void
language plpgsql security invoker set search_path = ''
as $$
declare
  fid uuid;
  clean_notes text := nullif(btrim(p_notes), '');
begin
  select c.family_id into fid from public.children c where c.id = p_child;
  if fid is null then
    raise exception 'child not found' using errcode = 'P0002';
  end if;
  if coalesce(cardinality(p_needs), 0) = 0 and clean_notes is null and p_has_disability_card is null then
    delete from public.child_support where child_id = p_child;
    return;
  end if;
  insert into public.child_support (child_id, family_id, needs, notes, has_disability_card)
  values (p_child, fid, coalesce(p_needs, '{}'), clean_notes, p_has_disability_card)
  on conflict (child_id) do update
    set needs = excluded.needs, notes = excluded.notes, has_disability_card = excluded.has_disability_card;
end;
$$;
revoke execute on function public.save_child_support(uuid, text[], text, boolean) from public, anon;
grant execute on function public.save_child_support(uuid, text[], text, boolean) to authenticated;

-- -----------------------------------------------------------------------------
-- 6. Privacy notice: a new version for the Egypt wording
-- -----------------------------------------------------------------------------
insert into public.privacy_versions (version) values ('privacy-2026-12-eg-draft');

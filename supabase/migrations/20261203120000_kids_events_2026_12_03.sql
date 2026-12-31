-- Kids' events found in the weekly refresh, checked 3 December 2026.
-- Added as drafts for the team to review and publish in the admin panel.
-- verified_on stays null until the team confirms the dates with the organiser.
--
-- 360 Camp publishes ages 4 to 12. The table stops at 131 months (under 11),
-- so max_age_months keeps that default and the description gives the real range.
-- No price is published, so the price columns stay null.
--
-- Not listed:
-- - Winter Wonderland season 5 (2026/27): TEC still had no official opening
--   date or prices (news report of 21 November 2026). A blog's claim of a
--   19 November opening is not confirmed.
-- - Trampo, CODED and other winter camps without published 2026/27 dates.
-- - Little World and Festival Land: no 2026/27 season dates found.
insert into public.kids_events (ref, title_ar, title_en, venue_ar, venue_en, governorate, area_ar, area_en, description_ar, description_en,
  starts_on, ends_on, hours_ar, hours_en, min_age_months, price_note_ar, price_note_en,
  url, source_url, source_checked_on, status) values
  ('360-camp-winter-2026', 'مخيم 360 الشتوي', '360 Camp Winter Camp',
   'مول 360', '360 Mall', 'hawalli', 'الزهراء', 'Zahra',
   'مخيم شتوي للأطفال من عمر 4 إلى 12 سنة في مول 360، مليء بالأنشطة والمغامرات خلال عطلة الشتاء.',
   'A winter camp for children aged 4 to 12 at 360 Mall, full of activities and adventures during the winter break.',
   '2026-12-20', '2026-12-31',
   'التوصيل والاستلام 9:30 صباحاً – 4:30 عصراً', 'Drop-off and pick-up 9:30–16:30', 48,
   'السعر غير منشور، اسأل عند التسجيل.', 'Price not published. Ask when registering.',
   'https://360-camp.com/register/', 'https://360-camp.com/', '2026-12-03', 'draft')
on conflict (ref) do nothing;

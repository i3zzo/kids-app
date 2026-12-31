-- Kids' events found in the weekly refresh, checked 17 December 2026.
-- Added as drafts for the team to review and publish in the admin panel.
-- verified_on stays null until the team confirms the dates with the organiser.
--
-- CODED Tech Winter Camp: ages 6 to 16 are published. The table stops at 131
-- months, so max_age_months keeps that default and the description gives the
-- real range. The page gives no full price (only "KD 85 off"), so the price
-- columns stay null. The page names two venues (CODED Campus in the Free Trade
-- Zone, and Argan Bedaya in Sabah Al Salem) and three different hour patterns,
-- so governorate, area and hours stay null for the team to confirm.
--
-- ASCC workshops (galaxy and rocket): the listing gives no price or ages, so
-- those stay null/default. ASCC is in Kuwait City (capital); the area is left
-- null because the listing does not name one.
--
-- Al Kout Mall New Year's Eve: the listing says there are kids' activities but
-- gives no hours, price or ages.
--
-- Harry Potter and the Philosopher's Stone in Concert: four shows at JACC,
-- 29 and 30 January 2027, ages 7 and up, tickets KWD 15 to 75 (Platinumlist
-- guide, updated 11 December 2026). No Kuwait ticket link was published.
--
-- Not listed:
-- - Winter Wonderland season 5 (2026/27): still no official opening date or
--   prices from TEC.
-- - Video Games Live (22 January 2027): no venue, price or age guidance found.
-- - KCAMP and other winter camps: no 2026/27 winter dates published.
insert into public.kids_events (ref, title_ar, title_en, venue_ar, venue_en, governorate, area_ar, area_en, description_ar, description_en,
  starts_on, ends_on, hours_ar, hours_en, min_age_months, max_age_months, price_min_kwd, price_max_kwd, price_note_ar, price_note_en,
  url, source_url, source_checked_on, status) values
  ('coded-tech-winter-camp-2026', 'مخيم كودد الشتوي للتكنولوجيا', 'CODED Tech Winter Camp',
   'كودد', 'CODED', null, null, null,
   'مخيم شتوي للأعمار من 6 إلى 16 سنة يتعلم فيه الأطفال البرمجة عبر الألعاب وهندسة الأجهزة والذكاء الاصطناعي وعوالم الواقع الافتراضي، بمشاريع عملية في كل فترة.',
   'A winter tech camp for ages 6 to 16. Children learn through coding games, hardware engineering, AI, and 3D and VR worlds, with hands-on projects in each two-week period.',
   '2026-12-20', '2027-01-27', null, null, 72, 131, null, null,
   'السعر الكامل غير منشور. يوجد خصم للإخوة ولحاملي بطاقة "بيتي" من بيت التمويل الكويتي.',
   'Full price not published. Sibling discounts and a KFH Baiti card discount are offered.',
   'https://coded.kw/winter-camp', 'https://coded.kw/winter-camp', '2026-12-17', 'draft'),
  ('ascc-galaxy-workshop-2026-12', 'ورشة اصنع مجرتك الخاصة', 'Create Your Own Wonderful Galaxy Workshop',
   'متحف الفضاء، مركز الشيخ عبدالله السالم الثقافي', 'Space Museum, Sheikh Abdullah Al Salem Cultural Centre', 'capital', null, null,
   'ورشة في متحف الفضاء يصمم فيها المشاركون مجرتهم الخاصة.',
   'A workshop at the Space Museum where participants design their own galaxy.',
   '2026-12-18', '2026-12-19', 'الجمعة 6:30 مساءً، السبت 6:00 مساءً', 'Friday 18:30, Saturday 18:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://listkuwait.com/en/listings/create-your-own-wonderful-galaxy-workshop',
   'https://listkuwait.com/en/listings/create-your-own-wonderful-galaxy-workshop', '2026-12-17', 'draft'),
  ('ascc-rocket-workshop-2026-12', 'ورشة أطلق صاروخك الخاص', 'Launch Your Own Rocket Workshop',
   'متحف الفضاء، مركز الشيخ عبدالله السالم الثقافي', 'Space Museum, Sheikh Abdullah Al Salem Cultural Centre', 'capital', null, null,
   'ورشة في متحف الفضاء يطلق فيها المشاركون صاروخهم الخاص.',
   'A workshop at the Space Museum where participants launch their own rocket.',
   '2026-12-18', '2026-12-19', '5:00 مساءً', '17:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://listkuwait.com/en/listings/launch-your-own-rocket-workshop',
   'https://listkuwait.com/en/listings/launch-your-own-rocket-workshop', '2026-12-17', 'draft'),
  ('al-kout-mall-new-years-eve-2026', 'احتفال ليلة رأس السنة في الكوت مول', 'New Year''s Eve at Al Kout Mall',
   'الكوت مول', 'Al Kout Mall', 'ahmadi', 'الفحيحيل', 'Fahaheel',
   'احتفال ليلة رأس السنة مع ألعاب نارية وفرق شعبية وأنشطة للأطفال وإسقاط البالونات.',
   'A New Year''s Eve celebration with fireworks, traditional bands, kids'' activities and a balloon drop.',
   '2026-12-31', '2026-12-31', null, null, 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/alkoutmall',
   'https://listkuwait.com/en/listings/fd750603-6fed-4913-a5a4-a57f9025bcbb', '2026-12-17', 'draft'),
  ('harry-potter-in-concert-kuwait-2027', 'حفل هاري بوتر وحجر الفيلسوف', 'Harry Potter and the Philosopher''s Stone in Concert',
   'مركز الشيخ جابر الأحمد الثقافي', 'Sheikh Jaber Al-Ahmad Cultural Centre (JACC)', 'capital', null, null,
   'عرض فيلم هاري بوتر وحجر الفيلسوف على الشاشة الكبيرة مع أوركسترا تعزف الموسيقى مباشرة. أربعة عروض في المسرح الوطني، للأعمار من 7 سنوات فما فوق.',
   'The film Harry Potter and the Philosopher''s Stone on a big screen with a live orchestra playing the score. Four shows at the National Theatre, for ages 7 and up.',
   '2027-01-29', '2027-01-30', 'الجمعة والسبت 3:00 عصراً و7:30 مساءً', 'Friday and Saturday 15:00 and 19:30', 84, 131, 15, 75,
   'من 15 إلى 75 د.ك حسب المقعد.', 'KWD 15 to 75 depending on the seat.',
   null, 'https://platinumlist.net/guide/harry-potter-film-concert-kuwait/', '2026-12-17', 'draft')
on conflict (ref) do nothing;

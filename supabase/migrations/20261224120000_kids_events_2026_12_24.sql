-- Kids' events found in the weekly refresh, checked 24 December 2026.
-- Added as drafts for the team to review and publish in the admin panel.
-- verified_on stays null until the team confirms the dates with the organiser.
--
-- Most rows come from List Kuwait, which reposts the organisers' Instagram
-- posts. Prices and ages that a listing does not give stay null/default, and
-- the price note says so.
--
-- Areas: Kashta Marina and the Salmiya Club Theatre are placed in Salmiya
-- (hawalli) from the map pin on their listings, which gives no address.
--
-- The Scientific Center camp: ages 6 to 12 are published. The table stops at
-- 131 months, so max_age_months keeps that default and the description gives the
-- real range. The same applies to the ArtSpace camps (ages 4 to 14).
--
-- Kuwait Reggio Center: only the Salmiya camp is listed. The Mansouriya one
-- ends on 24 December.
--
-- Gate Mall: the listing also has art workshops for adults, left out here.
--
-- Real Sciences: the listing gives the Flo Island dates as "November 19 to
-- January 31" without a year. The year comes from the listing's own 2026 dates.
--
-- One Piece and Lion King Kingdom: the listings have no age guidance.
--
-- Not listed:
-- - Winter Wonderland season 5 (2026/27): still no official opening date found.
-- - Super Talabat (from 7 January 2027, Salmiya Club Theatre): no source says it
--   is for children or families, and no closing date is announced.
-- - Cardxpo (28 January 2027): no venue or end date published.
-- - Kashta "mixed handcrafts for children" (25 December): the title and the
--   description (candle making) do not match.
-- - KCAMP: its winter page still shows earlier seasons.
insert into public.kids_events (ref, title_ar, title_en, venue_ar, venue_en, governorate, area_ar, area_en, description_ar, description_en,
  starts_on, ends_on, hours_ar, hours_en, min_age_months, max_age_months, price_min_kwd, price_max_kwd, price_note_ar, price_note_en,
  url, source_url, source_checked_on, status) values
  ('scientific-center-winter-camp-2026', 'المخيم الشتوي في المركز العلمي', 'Winter Camp at The Scientific Center',
   'المركز العلمي', 'The Scientific Center', 'hawalli', 'السالمية', 'Salmiya',
   'مخيم شتوي للأعمار من 6 إلى 12 سنة، فيه أنشطة إبداعية بالعربية والإنجليزية ورحلة ميدانية. التسجيل بالأسبوع عبر حساب المركز في إنستغرام.',
   'A winter camp for ages 6 to 12 with creative activities in Arabic and English and a field trip. Book by the week through the centre''s Instagram.',
   '2026-12-20', '2027-01-28', null, null, 72, 131, 35, 35,
   '35 د.ك للأسبوع، شاملة الرحلة الميدانية.', 'KWD 35 per week, field trip included.',
   'https://instagram.com/scicenterkw', 'https://listkuwait.com/en/listings/winter-camp-at-the-scientific-center-2026', '2026-12-24', 'draft'),
  ('artspace-winter-break-camps-2026', 'مخيمات آرت سبيس لعطلة الشتاء', 'ArtSpace Winter Break Camps',
   'آرت سبيس، المركز العلمي', 'ArtSpace, The Scientific Center', 'hawalli', 'السالمية', 'Salmiya',
   'مخيمات فنية على أسبوعين: 20–24 ديسمبر و27–31 ديسمبر. مخيم الفنون للأعمار من 4 إلى 14 سنة، ومخيما الخياطة والكروشيه من عمر 8 سنوات فما فوق.',
   'Art camps over two weeks: 20–24 December and 27–31 December. The creative art camp is for ages 4 to 14; the stitching and crochet camps are for ages 8 and up.',
   '2026-12-20', '2026-12-31', 'من الأحد إلى الخميس 10:00–13:00', 'Sun–Thu 10:00–13:00', 48, 131, 55, 100,
   'أسبوع واحد 55 د.ك، أسبوعان 100 د.ك. خصم 10% للإخوة.', 'One week KWD 55, two weeks KWD 100. 10% off for siblings.',
   'https://instagram.com/artspaceq8', 'https://listkuwait.com/en/listings/winter-break-camps', '2026-12-24', 'draft'),
  ('kuwait-reggio-center-winter-camp-2026-salmiya', 'المخيم الشتوي في مركز الكويت ريجيو، السالمية', 'Kuwait Reggio Center Winter Camp, Salmiya',
   'مركز الكويت ريجيو، السالمية', 'Kuwait Reggio Center, Salmiya', 'hawalli', 'السالمية', 'Salmiya',
   'مخيم شتوي للأعمار من سنتين إلى 8 سنوات. يمكن التسجيل في الأسابيع الثلاثة كلها أو في أسبوع محدد. من هم دون السنتين يُقبلون فقط إن كانوا مسجلين في المركز.',
   'A winter camp for ages 2 to 8. Book all three weeks or a single week. Under-2s are accepted only if they already attend the centre.',
   '2026-12-20', '2027-01-07', null, null, 24, 107, 80, 80,
   '80 د.ك للأسبوع.', 'KWD 80 per week.',
   'https://instagram.com/kuwaitreggiocenter', 'https://listkuwait.com/en/listings/kuwait-reggion-center-winter-camp', '2026-12-24', 'draft'),
  ('promenade-ice-academy-winter-camp-2026', 'المخيم الشتوي للتزلج على الجليد في البروميناد', 'Promenade Ice Academy Winter Camp',
   'أكاديمية البروميناد للتزلج، مجمع البروميناد', 'Promenade Ice Academy, The Promenade', 'hawalli', 'حولي', 'Hawalli',
   'مخيم تزلج على الجليد للمبتدئين، من خمس حصص مدة كل منها ساعة. دورتان: 20–24 ديسمبر و27–31 ديسمبر. الأماكن محدودة، والعمر غير مذكور.',
   'An ice-skating camp for beginners with five one-hour sessions. Two rounds: 20–24 December and 27–31 December. Places are limited, and no ages are published.',
   '2026-12-20', '2026-12-31', 'يومياً خلال كل دورة 14:00–15:00', 'Daily in each round 14:00–15:00', 0, 131, 50, 50,
   '50 د.ك للطفل لخمس حصص.', 'KWD 50 per child for five sessions.',
   'https://instagram.com/promenadeiceacademy', 'https://listkuwait.com/en/listings/promenade-ice-academy-winter-camp', '2026-12-24', 'draft'),
  ('gate-mall-kids-parties-2026-12', 'حفلات الأطفال في ذا جيت مول', 'Kids'' Parties at The Gate Mall',
   'قاعة تحت البحر، الطابق الثاني، ذا جيت مول', 'Under The Sea Hall, 2nd floor, The Gate Mall', 'ahmadi', 'العقيلة', 'Egaila',
   'حفلات للأطفال فيها موسيقى وترفيه ومفاجآت، في أيام محددة من ديسمبر: 17 و18 و24 و25 و31. العمر غير مذكور.',
   'Kids'' parties with music, entertainment and surprises on set days in December: 17, 18, 24, 25 and 31. No ages are published.',
   '2026-12-17', '2026-12-31', '20:00–22:00 في الأيام المذكورة فقط', '20:00–22:00, on the listed days only', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/thegatemallkwt', 'https://listkuwait.com/en/listings/gate-mall-dec-activities', '2026-12-24', 'draft'),
  ('clay-therapy-kids-plate-class-2026-12', 'ورشة الأطفال: اصنع صحنك ولوّنه', 'Kids Class: Create Your Plate + Color',
   'كلاي ثيرابي ستوديو، حديقة الشهيد (المرحلة الأولى)', 'Clay Therapy Studio, Al Shaheed Park (Phase One)', 'capital', null, null,
   'ورشة من يوم واحد مدتها نحو ساعتين، يصنع فيها الطفل صحناً من الطين ويزينه ويلونه. من عمر 4 سنوات، ومن هم دون العاشرة يحتاجون إلى مرافق. الأيام المتبقية في ديسمبر: 25 و26 و28 و29 و30.',
   'A one-day workshop of about 2 hours where children make, decorate and colour a clay plate. Ages 4 and up; under-10s need a parent or helper. Remaining December dates: 25, 26, 28, 29 and 30.',
   '2026-12-18', '2026-12-30', null, null, 48, 131, 22, 22,
   '22 د.ك، شاملة الحرق والتزجيج لقطعة واحدة.', 'KWD 22, including firing and glazing of one piece.',
   'https://instagram.com/claytherapystudio', 'https://listkuwait.com/en/listings/kids-class-create-your-plate-color', '2026-12-24', 'draft'),
  ('real-sciences-slime-flo-island-2026', 'ركن السلايم في فلو آيلاند', 'Real Sciences Slime Bar at Flo Island',
   'فلو آيلاند، شاطئ المسيلة', 'Flo Island, Messila Beach', 'mubarak_al_kabeer', 'المسيلة', 'Messila',
   'ركن من ريل ساينسز يصنع فيه الأطفال السلايم، ومنه سلايم يضيء في الظلام. الأوقات والأعمار غير مذكورة.',
   'A Real Sciences stand where children make slime, including glow-in-the-dark slime. No hours or ages are published.',
   '2026-11-19', '2027-01-31', null, null, 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/realsciences', 'https://listkuwait.com/en/listings/real-sciences-upcoming-events', '2026-12-24', 'draft'),
  ('kashta-kids-pottery-painting-2026-12-26', 'ورشة تلوين الفخار للأطفال', 'Kids Pottery Painting Workshop',
   'كشتة المارينا', 'Kashta Marina', 'hawalli', 'السالمية', 'Salmiya',
   'يختار الطفل قطعة فخار ويلونها بألوان الأكريليك ثم يأخذها معه إلى البيت. العمر غير مذكور.',
   'Children choose a pottery piece, paint it with acrylics and take it home. No ages are published.',
   '2026-12-26', '2026-12-26', '16:00', '16:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/thekashtah', 'https://listkuwait.com/en/listings/listing-fkhnnw', '2026-12-24', 'draft'),
  ('kashta-kids-pottery-shaping-2026-12-27', 'ورشة تشكيل الفخار للأطفال', 'Kids Pottery Shaping Workshop',
   'كشتة المارينا', 'Kashta Marina', 'hawalli', 'السالمية', 'Salmiya',
   'يتعلم الأطفال أساسيات تشكيل الطين وقوالب الجبس ثم يلونون قطعهم ويأخذونها معهم. العمر غير مذكور.',
   'Children learn the basics of shaping clay and plaster moulds, then paint their pieces and take them home. No ages are published.',
   '2026-12-27', '2026-12-27', '21:00', '21:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/thekashtah', 'https://listkuwait.com/en/listings/listing-0wb5ed', '2026-12-24', 'draft'),
  ('kashta-kids-string-art-2026-12-28', 'ورشة الرسم بالخيوط للأطفال', 'Kids String Art Workshop',
   'كشتة المارينا', 'Kashta Marina', 'hawalli', 'السالمية', 'Salmiya',
   'يملأ الأطفال رسمة جاهزة بالخيوط الملونة، مثل أرنب أو دب أو كتكوت، ويأخذونها معهم. العمر غير مذكور.',
   'Children fill in a ready-drawn design, such as a rabbit, bear or chick, with coloured thread and take it home. No ages are published.',
   '2026-12-28', '2026-12-28', '18:00', '18:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/thekashtah', 'https://listkuwait.com/en/listings/listing-wb2rml', '2026-12-24', 'draft'),
  ('lion-king-kingdom-play-2026-12', 'مسرحية مملكة لاين كنج', 'Lion King Kingdom (family play)',
   'مسرح الشامية', 'Shamiya Theatre', 'capital', 'الشامية', 'Shamiya',
   'مسرحية عائلية عن مغامرة في مملكة الأسود، فيها استعراضات غنائية وأزياء ملونة ومواقف كوميدية عن الشجاعة والصداقة وتحمل المسؤولية. العمر غير مذكور.',
   'A family play about an adventure in a lion kingdom, with songs, colourful costumes and comedy, on courage, friendship and responsibility. No ages are published.',
   '2026-12-29', '2026-12-31', '17:30', '17:30', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/eventatkw', 'https://listkuwait.com/en/listings/listing-wuwkuz', '2026-12-24', 'draft'),
  ('one-piece-play-2027-01', 'مسرحية ون بيس', 'One Piece (play)',
   'مسرح نادي السالمية', 'Salmiya Club Theatre', 'hawalli', 'السالمية', 'Salmiya',
   'مغامرة مسرحية كوميدية عن البحث عن الكنز والصداقة والعمل الجماعي، موجهة للعائلات والأصدقاء. العمر غير مذكور.',
   'A comic stage adventure about treasure hunting, friendship and teamwork, promoted for families and friends. No ages are published.',
   '2027-01-01', '2027-01-02', '18:30', '18:30', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/backstage.kw', 'https://listkuwait.com/en/listings/listing-otglnd', '2026-12-24', 'draft'),
  ('kashta-kids-magic-wand-2027-01-01', 'ورشة صناعة العصا السحرية للأطفال', 'Kids Magic Wand Workshop',
   'كشتة المارينا', 'Kashta Marina', 'hawalli', 'السالمية', 'Salmiya',
   'يصمم الأطفال عصا سحرية ويختارون ألوانها وزينتها ثم يأخذونها معهم. العمر غير مذكور.',
   'Children design a magic wand, choose its colours and decorations, and take it home. No ages are published.',
   '2027-01-01', '2027-01-01', '19:00', '19:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/thekashtah', 'https://listkuwait.com/en/listings/listing-th1epu', '2026-12-24', 'draft'),
  ('kashta-kids-air-dry-clay-2027-01-02', 'ورشة الصلصال الهوائي للأطفال', 'Kids Air-Dry Clay Workshop',
   'كشتة المارينا', 'Kashta Marina', 'hawalli', 'السالمية', 'Salmiya',
   'يشكل الأطفال قطعاً من الصلصال الهوائي ويزينون بها قاعدة من الكرتون بالشكل الذي يختارونه. العمر غير مذكور.',
   'Children shape pieces from air-dry clay and use them to decorate a cardboard base in a shape they choose. No ages are published.',
   '2027-01-02', '2027-01-02', '19:00', '19:00', 0, 131, null, null,
   'السعر غير منشور.', 'Price not published.',
   'https://instagram.com/thekashtah', 'https://listkuwait.com/en/listings/listing-g7ijif', '2026-12-24', 'draft'),
  ('video-games-live-kuwait-2027', 'حفل فيديو غيمز لايف', 'Video Games Live',
   'المسرح الوطني، مركز الشيخ جابر الأحمد الثقافي', 'National Theatre, Sheikh Jaber Al-Ahmad Cultural Centre (JACC)', 'capital', null, null,
   'حفل أوركسترا وكورال يعزف موسيقى أشهر ألعاب الفيديو مع عروض مرئية وإضاءة وفقرات تفاعلية. مدته 110 دقائق مع استراحة، للأعمار من 7 سنوات فما فوق.',
   'An orchestra and choir perform music from popular video games with synchronised video, lighting and interactive segments. 110 minutes with an interval, for ages 7 and up.',
   '2027-01-22', '2027-01-22', 'الجمعة 16:30 و20:30', 'Friday 16:30 and 20:30', 84, 131, 15, 75,
   'من 15 إلى 75 د.ك.', 'KWD 15 to 75.',
   'https://instagram.com/jacc_kw', 'https://listkuwait.com/en/listings/video-games-live', '2026-12-24', 'draft')
on conflict (ref) do nothing;

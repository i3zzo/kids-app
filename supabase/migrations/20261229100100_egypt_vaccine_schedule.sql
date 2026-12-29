-- =============================================================================
-- Kuwait -> Greater Cairo, part 2: Egypt's compulsory vaccination schedule
-- =============================================================================
-- A health reviewer MUST check every dose against the Ministry of Health and
-- Population (MOHP) schedule before launch. The app shows parents the review
-- note below until then.
--
-- MOHP's own table could not be downloaded, so this list was put together on
-- 29 Dec 2026 from published reports of it that agree with each other:
--   * Ages 0-18 months: youlyou.com/128219 (24 Dec 2026, "in effect through
--     December 2026") and elbalad.news/7132302 (6 Oct 2026).
--   * Injected polio (Salk) at 2, 4 and 6 months: masrawy.com (15 Apr 2024);
--     WHO/UNICEF coverage estimates 2026 record a third IPV dose since 2021.
--     An older report (youm7.com, 26 May 2025) lists it at 4 months only.
--   * School doses: youm7.com (13 Dec 2026) on the 2026/2027 school programme:
--     meningococcal AC in primary 1 and preparatory 1, Td in primary 2 and 4.
-- Reports differ on the 18-month booster: DTP in most, pentavalent in one.
--
-- School doses are given by grade, so their ages here are approximate (6, 7
-- and 9 years). Preparatory 1 is above the app's age range. Vitamin A
-- capsules are given at some visits but are not a vaccine, so they are left out.
-- The Minister of Health said on 10 Dec 2026 that a pneumococcal vaccine is
-- planned for the 2027/2028 budget: publish a new version when that starts.
-- =============================================================================

update public.vaccine_schedule_versions set is_current = false where is_current;

with v as (
  insert into public.vaccine_schedule_versions
    (code, title_ar, title_en, source_url, review_note_ar, review_note_en, is_current, published_at)
  values (
    'eg-mohp-2026',
    'جدول التطعيمات الإجبارية للأطفال – وزارة الصحة والسكان المصرية (2026)',
    'Egypt compulsory childhood vaccination schedule, Ministry of Health and Population (2026)',
    'https://www.mohp.gov.eg',
    'لسه محتاج مراجعة من مختص صحي. تطعيمات المدرسة بتتاخد حسب السنة الدراسية، فمواعيدها هنا تقريبية. اسأل الدكتور عن التطعيمات الإضافية زي الروتا والمكورات الرئوية.',
    'Pending review by a health professional. School vaccines are given by grade, so their dates here are approximate. Ask your doctor about extra vaccines such as rotavirus and pneumococcal.',
    true,
    now()
  )
  returning id
)
insert into public.vaccine_doses
  (version_id, vaccine_code, name_ar, name_en, dose_label_ar, dose_label_en, age_months, only_gender, sort_order)
select v.id, d.vaccine_code, d.name_ar, d.name_en, d.dose_label_ar, d.dose_label_en, d.age_months, null, d.sort_order
from v, (values
  -- Birth
  ('HBV',         'الالتهاب الكبدي (ب)',        'Hepatitis B (HBV)',                  'جرعة الميلاد (خلال 24 ساعة)', 'Birth dose (within 24 hours)', 0.0, 10),
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'الجرعة الصفرية', 'Zero dose',     0.0,  11),
  ('BCG',         'الدرن (BCG)',                'Tuberculosis (BCG)',                 'جرعة واحدة',     'Single dose',   0.0,  12),
  -- 2, 4 and 6 months
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'الجرعة الأولى',  'Dose 1',        2.0,  20),
  ('IPV',         'شلل الأطفال (حقن - سولك)',   'Polio injection (IPV, Salk)',        'الجرعة الأولى',  'Dose 1',        2.0,  21),
  ('DTP-HBV-Hib', 'التطعيم الخماسي',            'Pentavalent (DTP + Hepatitis B + Hib)', 'الجرعة الأولى',  'Dose 1',     2.0,  22),
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'الجرعة الثانية', 'Dose 2',        4.0,  40),
  ('IPV',         'شلل الأطفال (حقن - سولك)',   'Polio injection (IPV, Salk)',        'الجرعة الثانية', 'Dose 2',        4.0,  41),
  ('DTP-HBV-Hib', 'التطعيم الخماسي',            'Pentavalent (DTP + Hepatitis B + Hib)', 'الجرعة الثانية', 'Dose 2',     4.0,  42),
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'الجرعة الثالثة', 'Dose 3',        6.0,  60),
  ('IPV',         'شلل الأطفال (حقن - سولك)',   'Polio injection (IPV, Salk)',        'الجرعة الثالثة', 'Dose 3',        6.0,  61),
  ('DTP-HBV-Hib', 'التطعيم الخماسي',            'Pentavalent (DTP + Hepatitis B + Hib)', 'الجرعة الثالثة', 'Dose 3',     6.0,  62),
  -- 9, 12 and 18 months
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'الجرعة الرابعة', 'Dose 4',        9.0,  90),
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'الجرعة الخامسة', 'Dose 5',       12.0, 120),
  ('MMR',         'الحصبة والحصبة الألمانية والنكاف', 'Measles, Mumps, Rubella (MMR)', 'الجرعة الأولى', 'Dose 1',        12.0, 121),
  ('OPV',         'شلل الأطفال (فموي)',         'Polio drops (OPV)',                  'جرعة منشطة',     'Booster',      18.0, 180),
  ('DTP',         'الثلاثي البكتيري',           'DTP',                                'جرعة منشطة',     'Booster',      18.0, 181),
  ('MMR',         'الحصبة والحصبة الألمانية والنكاف', 'Measles, Mumps, Rubella (MMR)', 'الجرعة الثانية', 'Dose 2',       18.0, 182),
  -- At school
  ('MenAC',       'الالتهاب السحائي الثنائي (AC)', 'Meningococcal (AC)',              'في المدرسة: الصف الأول الابتدائي',  'At school: primary 1',  72.0, 720),
  ('Td',          'الثنائي كبار (دفتيريا وتيتانوس)', 'Diphtheria + Tetanus (Td)',     'في المدرسة: الصف الثاني الابتدائي', 'At school: primary 2',  84.0, 840),
  ('Td',          'الثنائي كبار (دفتيريا وتيتانوس)', 'Diphtheria + Tetanus (Td)',     'في المدرسة: الصف الرابع الابتدائي', 'At school: primary 4', 108.0, 1080)
) as d(vaccine_code, name_ar, name_en, dose_label_ar, dose_label_en, age_months, sort_order);

-- Children already in the app: anything marked given or skipped stays as their
-- record. Doses still "due" from the Kuwait schedule are generated rows, so
-- they are replaced by the Egyptian ones. We never guess that a dose given in
-- Kuwait covers an Egyptian one: the parent and doctor decide.
delete from public.child_vaccinations cv
using public.vaccine_doses d, public.vaccine_schedule_versions v
where d.id = cv.dose_id and v.id = d.version_id and not v.is_current and cv.status = 'due';

insert into public.child_vaccinations (child_id, family_id, dose_id, due_date)
select c.id, c.family_id, d.id, (c.birth_date + make_interval(months => d.age_months::int))::date
from public.children c
cross join public.vaccine_doses d
join public.vaccine_schedule_versions v on v.id = d.version_id and v.is_current
where d.only_gender is null or d.only_gender = c.gender
on conflict (child_id, dose_id) do nothing;

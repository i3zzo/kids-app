# The move to Cairo, explained

*Written for Ezzo, in plain language. Date: 29 December 2026.*

The app moved from Kuwait to Greater Cairo (Cairo, Giza and Qalyubia), got a new name, **Soghanan · صغنن**, and its Arabic is now Egyptian Arabic.

## What is different for a parent

| Part | Before | Now |
| --- | --- | --- |
| Phone number | +965 | Egyptian mobiles: 010, 011, 012 or 015 |
| Areas | 6 governorates | 7 zones: Central Cairo, East Cairo, New Cairo, South Cairo, North Cairo, Giza, October and Zayed |
| Prices | KD | Egyptian pounds |
| Reminder times | Kuwait time | Cairo time, correct through summer time |
| Vaccinations | Kuwait schedule | Egyptian compulsory schedule, 21 doses |
| Guides | 10 Kuwait guides | 10 Egyptian guides |
| Nationality groups | Kuwaiti, GCC, other | Egyptian, other Arab, other |
| Emergency number | 112 | Ambulance 123 |
| Arabic | Standard | Egyptian, in every screen, tip, guide and reminder |

## Where to change the name

The app shows its name from one file, `apps/mobile/src/lib/brand.ts` (and `apps/admin/src/lib/brand.ts` for the team's panel). The name under the phone icon, the link prefix and the store ID are in `apps/mobile/app.json`. **The store ID (`com.soghanan.app`) can't change after the first upload to a store.**

A few internal names still say "yahal": the local database project, browser storage keys, one scheduled job, and the default bot-check address `https://yahal.app`. Users don't see them. Renaming the storage keys would sign testers out and lose their language choice, so they stay.

## What happened to the Kuwait data

- **Places and events:** moved to a private archive (`archive_kuwait`) that the app can't reach. They can be copied back.
- **Guides:** hidden, not deleted, so steps families ticked are kept.
- **Offers:** turned back into drafts.
- **Vaccinations:** doses marked given or skipped stay in the child's record. Kuwait doses still due were replaced by the Egyptian ones. The app does not guess that a dose given in Kuwait covers an Egyptian one: that is for the parent and doctor.
- **Accounts:** people who signed up with a Kuwaiti number can still sign in. New accounts need an Egyptian number.

The move back is not automatic: going back to Kuwait would need a new migration.

## What nobody has checked yet

1. **The vaccination schedule.** It comes from Egyptian news reports and WHO/UNICEF data, not from an official document I could open. Reports differ on whether the 18-month booster is DTP or the five-in-one vaccine, and an older one lists the polio injection at 4 months only. School vaccines go by school year, so their dates are approximate.
2. **The guides.** Written from public reports. Every guide shows "not yet checked against the official source".
3. **Tips and supply hints** in Egyptian Arabic need the same paediatrician review as before.
4. **Brands.** Only 6 are shown, the ones seen on sale online. No wipes or baby-care brands yet.
5. **The privacy notice.** Egypt's Personal Data Protection Law has been fully in force since 1 November 2026. A lawyer must say which licences you need for children's and health data, and for keeping data outside Egypt.

## Where it is in the code

| Part | Where |
| --- | --- |
| Phones, zones, prices, time zone, archive | `supabase/migrations/20261229100000_cairo_schema.sql` |
| Vaccination schedule | `supabase/migrations/20261229100100_egypt_vaccine_schedule.sql` |
| Guides and brands | `supabase/migrations/20261229100200_egypt_content.sql` |
| Tips and supplies in Egyptian Arabic | `supabase/migrations/20261229100300_egyptian_arabic_content.sql` |
| Screen texts | `apps/mobile/src/lib/i18n/strings.ts` |
| AI tips (Cairo, answers in Egyptian Arabic) | `supabase/functions/_shared/tipsPrompt.ts` |

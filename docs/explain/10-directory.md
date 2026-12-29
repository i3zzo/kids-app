# The Explore directory has 451 sourced places in Greater Cairo

The Cairo list replaces the 363 Kuwait places. Every row stores its source link and the date it was read (29 December 2026). Nobody has called or visited these places yet, so every card shows "Details not yet confirmed by our team".

## Areas

Cairo and Giza alone are too coarse to filter on, so the directory uses seven areas in `places.governorate`. The neighbourhood is in `area_ar` and `area_en`.

| Area | Covers |
| --- | --- |
| `central_cairo` | Downtown, Zamalek, Manial, Old Cairo, El Sayeda Zeinab |
| `east_cairo` | Heliopolis, Nasr City, Sheraton, Gesr El Suez, Km 22 of the Ismailia road |
| `new_cairo` | New Cairo, Katameya, Rehab, Madinaty, Shorouk, Mostakbal City |
| `south_cairo` | Maadi, Mokattam, Helwan, Dar El Salam |
| `north_cairo` | Shoubra, Abbasseya, Ain Shams, El Marg, Obour, Shoubra El Khaymah |
| `giza` | Dokki, Mohandessin, Haram, Faisal, Imbaba, the first part of the Alexandria road |
| `october_zayed` | 6th of October, Sheikh Zayed, Beverly Hills, New Giza |

## What is in it

| | Central | East | New Cairo | South | North | Giza | October & Zayed | Total | With a price | With a phone |
|---|---|---|---|---|---|---|---|---|---|---|
| Activities | 13 | 6 | 19 | 5 | 1 | 5 | 20 | 69 | 50 | 5 |
| Schools | 5 | 22 | 43 | 22 | 6 | 9 | 10 | 117 | 18 | 0 |
| Nurseries | 1 | 8 | 10 | 9 | 4 | 8 | 7 | 47 | 11 | 5 |
| Hospitals | 8 | 7 | 0 | 10 | 6 | 3 | 1 | 35 | 0 | 13 |
| Medical centres | 4 | 6 | 1 | 3 | 7 | 0 | 0 | 21 | 0 | 3 |
| Paediatricians | 4 | 7 | 7 | 10 | 11 | 10 | 3 | 52 | 2 | 6 |
| Therapy & rehab | 3 | 15 | 4 | 22 | 11 | 18 | 2 | 75 | 0 | 0 |
| Toy stores | 0 | 6 | 4 | 4 | 1 | 2 | 3 | 20 | 0 | 6 |
| Kids' clothing | 0 | 3 | 2 | 1 | 4 | 4 | 1 | 15 | 0 | 5 |
| **Total** | 38 | 80 | 90 | 86 | 51 | 59 | 47 | **451** | 81 | 43 |

84 places carry a special-needs tag. Support services has no entries yet.

## Where it came from

| Section | Sources |
| --- | --- |
| Schools | edarabia.com |
| Nurseries | edarabia.com, nawy.com, propertyfinder.eg, Egypt Yellow Pages |
| Hospitals and medical centres | German embassy list (February 2026), UK government list, Swedish embassy list (May 2019), edarabia.com |
| Paediatricians | UK and Swedish lists, misrconnect.com, Egypt Yellow Pages (including 27 Tabarak Children's Hospital branches) |
| Therapy & rehab, special-needs schools | Egypt Yellow Pages, Cairo American College |
| Activities | kidzapp.com, cairo360.com, edarabia.com |
| Toy and clothing stores | bingo.eg, Alshaya (H&M), cairoscene.com, Egypt Yellow Pages |

Some pages were read from copies saved between October and December 2026, not live.

## Rules followed

- A price is entered only when a source shows it in Egyptian pounds. Schools priced in dollars, pounds sterling or euros have the amount in the note instead.
- The note on each price says when it is weak. Eight activity prices come from an undated guide and are probably too low. Nine museum prices are the Egyptian student ticket of January 2025. Ten nursery fees come from an undated guide.
- Special-needs tags come only from what the listing says or its name. 68 places say only "special needs", so their card says to ask which needs, and they don't appear when a parent filters for one need.
- Places whose source gave no clear area were left out, including several schools at Km 27 to 30 of the Ismailia and Suez roads.
- Giza Zoo is left out because it is closed for renovation. News reports give a 2027 reopening.
- Descriptions and notes are in Egyptian Arabic. **Arabic names are mostly our transliterations, so they need a check.**

## Gaps

- **Phones:** only 43 places have one. Egypt Yellow Pages hides numbers behind a button.
- **Hospitals:** none in New Cairo and only one in October and Zayed. 39 hospitals and medical centres come from a list that doesn't say whether they see children, and their cards say so.
- **Yellow Pages coverage:** it lists 239 special-needs centres and over 2,000 paediatricians across Egypt. We read 8 pages of the first and one of the second.
- **Mothercare:** no current store list for Egypt was found.
- **Government schools and health units** are not included.

## Updating it

Edit `supabase/directory/places.csv`, then run `node scripts/directory-csv-to-sql.mjs > supabase/migrations/<timestamp>_<name>.sql`. Rows are matched by `ref`, so this updates places and keeps the team's status and "Verified on".

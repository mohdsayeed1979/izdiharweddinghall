# Izdihar ASP.NET Sites — Research and Design Directions

Researched 2026-12-06. The original Next.js site in the repository root is used only as a source of
verified content and images; it is not modified.

## Research summary

- **Riyadh wedding hall listings** (Arabia Weddings "Most Luxurious Wedding Halls in Riyadh") sell on
  capacity, district, women's/men's sections and "palace / crystal / ballroom" grandeur.
  https://arabiaweddings.com/tips/most-luxurious-wedding-halls-riyadh
- **Top hotel wedding sites** in Riyadh (Ritz-Carlton, Fairmont, St. Regis, Four Seasons) lean on dark,
  atmospheric photography, restraint, white space and a short homepage.
  https://www.fairmont.com/riyadh/weddings · https://www.cvent.com/en/blog/hospitality/wedding-venue-website-design
- **Saudi heritage colour:** Diriyah Company and Pantone released "Diriyah Tan", drawn from Najdi mudbrick
  at At-Turaif; the Saudi tourism identity uses Taif-rose tones. https://arab.news/83n9z
- **2026 wedding palettes:** burgundy, plum, deep blues and "cream with depth" (The Knot, Arabia Weddings).
  https://www.arabiaweddings.com/tips/new-era-wedding-color-what-2026-has-store
- **Bilingual / RTL:** set `dir="rtl"` on `<html>`, use CSS logical properties, size Arabic ~15% larger,
  keep the language switch one tap away, one URL per language (`?lang=en`).
  https://firefox-source-docs.mozilla.org/code-quality/coding-style/rtl_guidelines.html
- **Arabic web fonts (Google Fonts):** Reem Kufi (cultural/architectural), Amiri and Noto Naskh (classical
  serif), IBM Plex Sans Arabic / Tajawal (modern sans).
- **Venue photos:** charcoal walls, crystal-strand ceiling, blush and white flowers, white pedestals.
  Palettes are tuned to flatter this.

## Design directions (all deliberately unlike the earlier ivory / champagne-gold redesign)

| # | Name | Palette | Type | Layout |
|---|------|---------|------|--------|
| 1 | Najdi Night | emerald night #0F2E2A, #173F39, mudbrick tan #C08A5B, sand #E6D2B5, henna red #7A2E2A | Reem Kufi + Marcellus | Cinematic full-bleed hero, Najdi arch image windows, triangle-motif dividers |
| 2 | Taif Rose | blush #F7EEF0, rose #E3B7C0, deep rose #B05C79, plum #4A1D3A, sage #8C9A86 | Amiri + Playfair Display | Light, editorial magazine, asymmetric collages, oversized serif headlines |
| 3 | Crystal Noir | onyx #0B0C10, graphite #23262E, platinum #C9CED6, ice #9FC3D9, white | IBM Plex Sans Arabic + Bodoni Moda | Ultra-minimal grid, glass panels, horizontal gallery strip, sparkle accents |

## Assumptions

- Only verified facts are used (see `_source-content/venue.xml`). No reviews, menus or packages invented.
- Original images 01 and 05 are identical, so 8 unique photos are used.
- Booking enquiries are saved to `App_Data` and offered via WhatsApp; SMTP email is optional config.
- Each site is an ASP.NET Web Forms **Web Site** project (VB.NET, .NET Framework 4.8), opened in
  Visual Studio 2019 via File > Open > Web Site.

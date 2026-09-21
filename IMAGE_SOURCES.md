# Image Sources — Izdihar Wedding Hall Website

All 9 images below are the real venue photographs published on the ZafafWorld listing for
Holiday Inn Riyadh - Izdihar. Originals are preserved unmodified in `public/images/originals/`;
enhanced masters in `public/images/enhanced/`; web-optimized responsive sizes in
`public/images/optimized/`.

**Source URL (all images):** https://zafafworld.net/en/listings/holiday-inn-riyadh-izdihar
**Source platform:** ZafafWorld
**Gallery upload date on source:** 2026-08-24

| # | File | Original CDN path |
|---|---|---|
| 01 | izdihar-venue-01.webp | `gallery/2d5b49d6-f789-46bc-8787-97cc75ef63f2/2026-08-24/...` |
| 02 | izdihar-venue-02.webp | `gallery/176af058-90c9-4b41-b4fc-f8ae0acedecb/2026-08-24/...` |
| 03 | izdihar-venue-03.webp | `gallery/b9dc069d-7ce6-4fa0-bc91-40a13402b010/2026-08-24/...` |
| 04 | izdihar-venue-04.webp | `gallery/79d00043-8242-4f93-832b-e159c616b56c/2026-08-24/...` |
| 05 | izdihar-venue-05.webp | `gallery/6cfeda24-4a19-401e-934f-2f70ec290c5d/2026-08-24/...` |
| 06 | izdihar-venue-06.webp | `gallery/77011019-1034-4f17-abcc-7a91076bc22a/2026-08-24/...` |
| 07 | izdihar-venue-07.webp | `gallery/b62211ab-e647-4e12-ab22-07ee75e7449c/2026-08-24/...` |
| 08 | izdihar-venue-08.webp | `gallery/19ff5fb4-9b18-4f79-bc15-12b222e25dd8/2026-08-24/...` |
| 09 | izdihar-venue-09.webp | `gallery/8a74feb2-ddee-44d5-91eb-a3eb01a70a2a/2026-08-24/...` |

## Processing pipeline

Script: [`scripts/process-images.mjs`](./scripts/process-images.mjs) (Node + `sharp`).

For every original:

1. Copy preserved untouched in `public/images/originals/`.
2. **Enhanced master** (`public/images/enhanced/<name>.webp`, quality 92):
   - Brightness +4%, saturation +3% (`modulate`)
   - Subtle contrast lift (`linear(1.04, -6)`)
   - Light sharpening (`sigma: 0.6`)
   - No AI generation, no fake HDR, no added elements — same photograph, same architecture,
     same people, same decorations.
3. **Responsive optimized sizes** generated from the enhanced master at 480 / 768 / 1024 / 1440 /
   1920px width, WebP format, quality 78–82.

## Usage on website

| File | Used as |
|---|---|
| izdihar-venue-01 | Hero background (home), OpenGraph/Twitter image |
| izdihar-venue-02 | Women's Hall section |
| izdihar-venue-03 | The Izdihar Experience section |
| izdihar-venue-04 | Bridal Suite section |
| izdihar-venue-05 | Final CTA background |
| izdihar-venue-06–09 | Gallery masonry grid + lightbox (all 9 images shown in gallery) |

To regenerate optimized assets after adding new originals: `npm run process-images`.

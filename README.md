# Izdihar Wedding Hall — Website

A bilingual (English / Arabic RTL) luxury wedding-venue website for **Izdihar Wedding Hall**,
Riyadh, Saudi Arabia. Built with Next.js 14 (App Router), TypeScript, Tailwind CSS, and Framer
Motion. All venue facts, images, and contact details are sourced from the venue's ZafafWorld
listing — see [RESEARCH.md](./RESEARCH.md), [FACT_CHECK.md](./FACT_CHECK.md), and
[IMAGE_SOURCES.md](./IMAGE_SOURCES.md).

## Getting started

```bash
npm install
npm run dev
```

Open http://localhost:3000 (redirects to `/en`).

## Scripts

| Command | Description |
|---|---|
| `npm run dev` | Start the dev server |
| `npm run build` | Production build |
| `npm run start` | Serve the production build |
| `npm run lint` | Run ESLint |
| `npm run process-images` | Regenerate enhanced/optimized image assets from `public/images/originals` |

## Project structure

```
src/
  app/
    [locale]/           # en / ar routes (layout sets <html lang dir>)
      page.tsx           # Home page — all sections
      gallery/page.tsx    # Dedicated gallery page
      layout.tsx          # Fonts, metadata, JSON-LD, Chatbot, MobileActionBar
    api/inquiries/route.ts  # Lead-capture endpoint (rate-limited, validated)
    sitemap.ts / robots.ts
  components/            # Navbar, Hero, sections, Gallery+Lightbox, Chatbot, forms, Footer...
  lib/
    dictionaries/en.ts, ar.ts  # All copy, typed and mirrored 1:1
    i18n.ts               # Locale helpers
    data.ts               # Loads data/izdihar.json + data/gallery.json
    chatbot.ts             # Local, verified-facts-only FAQ matcher
data/
  izdihar.json            # Structured venue facts (source of truth for the app)
  gallery.json            # Gallery captions (en/ar) per image
public/images/
  originals/               # Untouched source images — never overwritten
  enhanced/                 # Full-resolution retouched masters
  optimized/                 # Responsive WebP sizes (480–1920px)
scripts/process-images.mjs  # Sharp-based enhancement + responsive export
```

## Internationalization

Locale-prefixed routing (`/en`, `/ar`) via `src/middleware.ts`, which redirects unprefixed paths
to the default locale. Arabic renders RTL with `dir="rtl"` on `<html>` and uses Noto Kufi Arabic;
English uses Cormorant Garamond (display) + Inter (UI). Language switching preserves the current
path.

## AI Concierge

`src/components/Chatbot.tsx` + `src/lib/chatbot.ts` implement a keyword-matched FAQ assistant
backed entirely by `data/izdihar.json` — no external API key required, no hallucinated answers.
Unmatched questions fall back to a "let our event team confirm" message with WhatsApp / quote
CTAs, per the no-hallucination requirement in [FACT_CHECK.md](./FACT_CHECK.md).

## Lead capture

`POST /api/inquiries` validates and rate-limits submissions from the Wedding Planner form. It
currently logs structured inquiries server-side; wire it to email/CRM by replacing the
`console.log` call with your provider of choice.

## Environment variables

See [.env.example](./.env.example) / [ENVIRONMENT.md](./ENVIRONMENT.md).

## Deployment

See [DEPLOYMENT.md](./DEPLOYMENT.md).

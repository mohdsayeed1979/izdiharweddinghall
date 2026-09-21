# Environment variables

This audit checked every `process.env.*` reference in `src/`. Only **one** environment variable
is actually read by the application code:

| Variable | Required | Server/Client | Purpose | Configure in Vercel? |
|---|---|---|---|---|
| `NEXT_PUBLIC_SITE_URL` | Optional (safe fallback) | Client + Server (public, embedded at build/runtime) | Canonical URL used for `alternates.canonical`, hreflang, OpenGraph/Twitter image URLs, `sitemap.ts`, and `robots.ts` | Yes, recommended — set to the real Vercel/production domain once known |

If `NEXT_PUBLIC_SITE_URL` is unset, every usage falls back to the literal string
`https://izdiharweddinghall.com` (see `src/app/[locale]/layout.tsx`, `src/app/sitemap.ts`,
`src/app/robots.ts`) — the site builds and runs correctly either way; only canonical/OG URLs would
point at the wrong domain until it's set.

## Variables that do NOT exist in this codebase (intentionally not added)

The following were considered per the project brief but are **not used anywhere in the code**, so
they are deliberately left out of `.env.example` to avoid inventing unnecessary configuration:

- `OPENAI_API_KEY` — the AI Concierge (`src/lib/chatbot.ts`) is a local, rule-based FAQ matcher
  against `data/izdihar.json`. It calls no external LLM API and needs no key.
- `NEXT_PUBLIC_WHATSAPP_URL` — the WhatsApp link is read from `data/izdihar.json`
  (`contact.whatsappUrl`), not from an environment variable.
- `NEXT_PUBLIC_MAP_URL` — the Google Maps link is read from `data/izdihar.json`
  (`location.mapUrl`), not from an environment variable.
- `NEXT_PUBLIC_GOOGLE_MAPS_API_KEY` — the map section embeds a plain `google.com/maps?...&output=embed`
  iframe, which requires no API key.
- `NEXT_PUBLIC_GA_ID`, `NEXT_PUBLIC_CLARITY_PROJECT_ID` — no analytics scripts are installed.

If any of these are wanted in future (e.g. wiring the AI Concierge to a real LLM, or adding
analytics), add the variable to `.env.example` and read it via `process.env` at that time — do not
pre-configure unused variables in Vercel.

## Setup

Copy `.env.example` to `.env.local` for local development and adjust `NEXT_PUBLIC_SITE_URL` if
needed. No secrets are required to run this project locally or in production today.

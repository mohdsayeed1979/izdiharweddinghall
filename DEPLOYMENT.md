# Deployment

1. Set environment variables (see `.env.example` / `ENVIRONMENT.md`) on your hosting platform.
2. `npm install && npm run build`.
3. Deploy the `.next` build output with `npm run start`, or deploy directly to Vercel (zero-config
   for Next.js 14 App Router).
4. Point `NEXT_PUBLIC_SITE_URL` at the production domain so `sitemap.ts`, `robots.ts`, and Open
   Graph URLs resolve correctly.
5. Re-run `npm run process-images` locally before deploying if new source photos are added to
   `public/images/originals/`; optimized/enhanced output is committed alongside originals.

## ⚠️ Lead persistence — read before relying on the quote form

`POST /api/inquiries` (see `src/app/api/inquiries/route.ts`) currently:

1. Validates and sanitizes the submitted fields (name/phone required).
2. Rate-limits per IP using an **in-memory `Map`**.
3. Writes the inquiry to `console.log` only.
4. Returns `{ ok: true }` to the browser, which shows the "thank you" success state.

**It does not send an email, does not call a CRM/webhook, and does not write to a database.**
On Vercel, `console.log` output only reaches ephemeral function logs (visible in the Vercel
dashboard for a limited retention window) — it is **not** a permanent or business-usable lead
store. Anyone relying on this form to actually receive wedding inquiries **will lose leads**
until this is wired to a real destination (e.g. Resend/SendGrid email, a Slack/WhatsApp Business
webhook, Airtable, or a database). This is a known limitation, not a bug — implementing
persistence requires a decision on where leads should go, which was intentionally left for the
site owner to choose rather than assumed.

Additionally, the in-memory rate limiter resets whenever a new serverless function instance is
spun up (Vercel does not guarantee a warm, shared instance across requests), so it is
best-effort only and should not be treated as a strict guarantee under load.

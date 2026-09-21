# Research — Izdihar Wedding Hall Website

## Source of truth

**ZafafWorld listing:** https://zafafworld.net/en/listings/holiday-inn-riyadh-izdihar

The listing identifies the venue as **"Holiday Inn Riyadh - Izdihar"**. This project rebrands the
customer-facing website as **Izdihar Wedding Hall** (قاعة الازدهار للأفراح والمناسبات), using facts,
images, and contact details sourced exclusively from the listing above.

## Venue facts extracted

| Field | Value | Source location on page |
|---|---|---|
| Venue category | Hotel-Venue | Breadcrumb / category tag |
| City | Riyadh, Saudi Arabia | Header |
| Starting price | 350 SAR | "Starting price" quick fact + pricing panel |
| Booking deposit | 25% | Pricing panel ("Booking Deposit: 25%") |
| Women's Hall Capacity | 350 guests | Specifications & capacity section |
| Bridal Suite | Available | Features & Added Services |
| External Catering | Allowed | Features & Added Services |
| In-house Catering | Available | Features & Added Services + Specifications |
| Halal Certified | Yes | Features & Added Services |
| Prayer Room / Musala | Available | Features & Added Services |
| Valet Parking | Available | Features & Added Services + Parking Details |
| Private Parking | Available | Parking Details ("Valet parking and private parking available") |
| Airport Shuttle | Available | Features & Added Services |
| Concierge Service | Available | Features & Added Services |
| Fitness Center | Available | Features & Added Services |
| Restaurant on site | Available | Features & Added Services |
| Room Accommodation | Available | Features & Added Services |
| Reviews | 0 (none available) | Customer Reviews section |

## Contact information extracted

| Channel | Value | Notes |
|---|---|---|
| WhatsApp | +966 56 229 1852 | Extracted from live `href="https://wa.me/966562291852"` link |
| Phone | +966 56 229 1852 | Extracted from live `href="tel:+966562291852"` link |
| Email | holidayinnriyadh@gmail.com | Displayed as plain text on listing |
| Coordinator | "venue coordinator" (generic label, no personal name published) | Booking & Inquiries Coordinator section |
| Map | https://maps.app.goo.gl/NJVoYVAhLkmRtPAz9 | Extracted from live "Open in Maps" link |

## Image inventory

9 gallery images were identified and downloaded from ZafafWorld's media CDN
(`media.zafafworld.net/zafafworld-media/gallery/...`), uploaded 2026-08-24. Full documentation of
each file, its source URL, and processing is in [IMAGE_SOURCES.md](./IMAGE_SOURCES.md).

## Design direction

The new site deliberately does **not** reuse ZafafWorld's header, navigation, card layout, or
color system. ZafafWorld is a multi-vendor marketplace with a warm cream/gold aggregator look;
Izdihar Wedding Hall is built as a single-venue luxury brand site with a deep charcoal/champagne
palette, Cormorant Garamond display type, and an editorial, cinematic layout — see
`tailwind.config.ts` for the token system.

## Competitor / category context

Riyadh's luxury wedding-hall category (women's ballrooms attached to 4–5★ hotels) typically
converts through three channels: WhatsApp, a "check availability" request, and a formal quote
form — never a self-serve online booking/payment flow, since deposits and final terms are agreed
directly with an event coordinator. The site's CTA structure (Check Your Date / Request a Quote /
WhatsApp) mirrors this real-world sales motion rather than an e-commerce checkout.

## SEO strategy

See [SEO.md](./SEO.md) for target keywords, metadata, and structured data implementation.

import Link from "next/link";
import type { Dictionary } from "@/lib/dictionaries/en";
import { venue, whatsappLink } from "@/lib/data";
import LanguageSwitcher from "./LanguageSwitcher";

export default function Footer({ dict, locale }: { dict: Dictionary; locale: string }) {
  const links = [
    { href: `/${locale}#hall`, label: dict.nav.hall },
    { href: `/${locale}#weddings`, label: dict.nav.weddings },
    { href: `/${locale}/gallery`, label: dict.nav.gallery },
    { href: `/${locale}#features`, label: dict.nav.features },
    { href: `/${locale}#pricing`, label: dict.nav.pricing },
    { href: `/${locale}#plan`, label: dict.nav.checkDate },
    { href: `/${locale}#location`, label: dict.nav.location },
    { href: `/${locale}#faq`, label: dict.nav.faq },
  ];

  return (
    <footer className="border-t border-white/10 bg-charcoal pb-28 pt-16 lg:pb-16">
      <div className="mx-auto max-w-content px-5 lg:px-10">
        <div className="grid gap-10 sm:grid-cols-2 lg:grid-cols-4">
          <div>
            <Link href={`/${locale}`} className="font-display text-2xl tracking-widest text-champagne">
              IZDIHAR
            </Link>
            <p className="mt-4 max-w-xs text-sm text-white/60">{dict.footer.tagline}</p>
          </div>

          <div>
            <p className="mb-4 text-xs tracking-widest2 text-white/50">{dict.footer.linksTitle}</p>
            <ul className="space-y-2">
              {links.map((l) => (
                <li key={l.href}>
                  <a href={l.href} className="text-sm text-white/70 hover:text-champagne transition-colors">
                    {l.label}
                  </a>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <p className="mb-4 text-xs tracking-widest2 text-white/50">{dict.footer.contactTitle}</p>
            <ul className="space-y-2 text-sm text-white/70">
              <li>
                <a href={`tel:${venue.contact.phone}`} className="hover:text-champagne transition-colors">
                  {venue.contact.phone}
                </a>
              </li>
              <li>
                <a href={whatsappLink(locale)} target="_blank" rel="noopener noreferrer" className="hover:text-champagne transition-colors">
                  WhatsApp
                </a>
              </li>
              <li>
                <a href={`mailto:${venue.contact.email}`} className="hover:text-champagne transition-colors">
                  {venue.contact.email}
                </a>
              </li>
              <li>{venue.location.city}, {venue.location.country}</li>
            </ul>
          </div>

          <div>
            <p className="mb-4 text-xs tracking-widest2 text-white/50">{dict.footer.languageTitle}</p>
            <LanguageSwitcher locale={locale} theme="dark" />
          </div>
        </div>

        <div className="mt-14 flex flex-col gap-3 border-t border-white/10 pt-8 text-xs text-white/40 sm:flex-row sm:items-center sm:justify-between">
          <p>© {new Date().getFullYear()} Izdihar Wedding Hall. {dict.footer.rights}</p>
          <p>{dict.footer.sourceNote}</p>
        </div>
      </div>
    </footer>
  );
}

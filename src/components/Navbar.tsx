"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import type { Dictionary } from "@/lib/dictionaries/en";
import LanguageSwitcher from "./LanguageSwitcher";

export default function Navbar({ dict, locale }: { dict: Dictionary; locale: string }) {
  const [scrolled, setScrolled] = useState(false);
  const [open, setOpen] = useState(false);

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 40);
    window.addEventListener("scroll", onScroll);
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  const links = [
    { href: `/${locale}#hall`, label: dict.nav.hall },
    { href: `/${locale}#weddings`, label: dict.nav.weddings },
    { href: `/${locale}/gallery`, label: dict.nav.gallery },
    { href: `/${locale}#features`, label: dict.nav.features },
    { href: `/${locale}#pricing`, label: dict.nav.pricing },
    { href: `/${locale}#location`, label: dict.nav.location },
    { href: `/${locale}#faq`, label: dict.nav.faq },
  ];

  return (
    <header
      className={`fixed inset-x-0 top-0 z-40 transition-all duration-500 ${
        scrolled
          ? "bg-[rgba(255,253,248,0.94)] backdrop-blur-md shadow-[0_10px_30px_rgba(37,35,33,0.08)] border-b border-border"
          : "bg-[rgba(255,253,248,0.55)] backdrop-blur-sm"
      }`}
    >
      <nav className="mx-auto flex max-w-content items-center justify-between px-5 py-4 lg:px-10">
        <Link href={`/${locale}`} className="font-display text-xl tracking-widest text-charcoal">
          IZDIHAR
        </Link>

        <div className="hidden items-center gap-8 lg:flex">
          {links.map((link) => (
            <a
              key={link.href}
              href={link.href}
              className="gold-line text-sm tracking-wide text-charcoal/80 hover:text-champagne transition-colors"
            >
              {link.label}
            </a>
          ))}
        </div>

        <div className="hidden items-center gap-6 lg:flex">
          <LanguageSwitcher locale={locale} />
          <a
            href={`/${locale}#plan`}
            className="rounded-full border border-champagne px-5 py-2 text-xs tracking-widest text-charcoal transition-colors hover:bg-champagne"
          >
            {dict.nav.checkDate}
          </a>
        </div>

        <button
          aria-label="Menu"
          className="flex flex-col gap-1.5 lg:hidden"
          onClick={() => setOpen((v) => !v)}
        >
          <span className={`h-px w-6 bg-charcoal transition-transform ${open ? "translate-y-2 rotate-45" : ""}`} />
          <span className={`h-px w-6 bg-charcoal transition-opacity ${open ? "opacity-0" : ""}`} />
          <span className={`h-px w-6 bg-charcoal transition-transform ${open ? "-translate-y-2 -rotate-45" : ""}`} />
        </button>
      </nav>

      {open && (
        <div className="border-t border-border bg-warm-white px-5 pb-8 pt-4 lg:hidden">
          <div className="flex flex-col gap-4">
            {links.map((link) => (
              <a
                key={link.href}
                href={link.href}
                onClick={() => setOpen(false)}
                className="text-sm tracking-wide text-charcoal/80"
              >
                {link.label}
              </a>
            ))}
            <div className="flex items-center justify-between pt-2">
              <LanguageSwitcher locale={locale} />
              <a
                href={`/${locale}#plan`}
                onClick={() => setOpen(false)}
                className="rounded-full border border-champagne px-5 py-2 text-xs tracking-widest text-charcoal"
              >
                {dict.nav.checkDate}
              </a>
            </div>
          </div>
        </div>
      )}
    </header>
  );
}

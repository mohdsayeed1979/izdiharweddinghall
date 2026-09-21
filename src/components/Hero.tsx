"use client";

import Image from "next/image";
import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";
import { whatsappLink } from "@/lib/data";

export default function Hero({ dict, locale }: { dict: Dictionary; locale: string }) {
  return (
    <section className="relative flex h-[100svh] min-h-[640px] w-full items-end overflow-hidden">
      <Image
        src="/images/optimized/izdihar-venue-01-1920.webp"
        alt="Izdihar Wedding Hall — grand ballroom"
        fill
        priority
        sizes="100vw"
        className="object-cover"
      />
      <div className="absolute inset-0 bg-gradient-to-t from-charcoal via-charcoal/50 to-charcoal/20" />
      <div className="absolute inset-0 bg-gradient-to-b from-charcoal/60 via-transparent to-transparent" />

      <div className="relative z-10 mx-auto w-full max-w-content px-5 pb-20 pt-40 lg:px-10 lg:pb-28">
        <motion.p
          initial={{ opacity: 0, y: 12 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.8, ease: [0.22, 1, 0.36, 1] }}
          className="mb-5 text-xs tracking-widest2 text-champagne"
        >
          {dict.hero.kicker}
        </motion.p>

        <h1 className="font-display text-balance text-5xl leading-[1.05] text-warm-white sm:text-6xl lg:text-8xl">
          {dict.hero.titleLines.map((line, i) => (
            <motion.span
              key={line}
              initial={{ opacity: 0, y: 24 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.9, delay: 0.15 * i, ease: [0.22, 1, 0.36, 1] }}
              className="block"
            >
              {line}
            </motion.span>
          ))}
        </h1>

        <motion.p
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ duration: 1, delay: 0.6 }}
          className="mt-6 max-w-lg text-lg text-ivory/85"
        >
          {dict.hero.subtitle}
        </motion.p>

        <motion.div
          initial={{ opacity: 0, y: 12 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.8, delay: 0.8 }}
          className="mt-10 flex flex-wrap gap-4"
        >
          <a
            href={`/${locale}#plan`}
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-transform hover:scale-[1.03]"
          >
            {dict.hero.ctaPrimary}
          </a>
          <a
            href={`/${locale}#plan`}
            className="rounded-full border border-ivory/40 px-7 py-3 text-xs tracking-widest text-ivory transition-colors hover:border-champagne hover:text-champagne"
          >
            {dict.hero.ctaSecondary}
          </a>
          <a
            href={whatsappLink(locale)}
            target="_blank"
            rel="noopener noreferrer"
            className="rounded-full border border-ivory/40 px-7 py-3 text-xs tracking-widest text-ivory transition-colors hover:border-champagne hover:text-champagne"
          >
            {dict.hero.ctaWhatsapp}
          </a>
        </motion.div>
      </div>
    </section>
  );
}

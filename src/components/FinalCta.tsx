"use client";

import Image from "next/image";
import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";
import { whatsappLink } from "@/lib/data";

export default function FinalCta({ dict, locale }: { dict: Dictionary; locale: string }) {
  return (
    <section className="relative overflow-hidden py-32">
      <Image
        src="/images/optimized/izdihar-venue-05-1920.webp"
        alt="Izdihar Wedding Hall"
        fill
        sizes="100vw"
        className="object-cover"
      />
      <div className="absolute inset-0 bg-charcoal/70" />

      <div className="relative mx-auto max-w-3xl px-5 text-center">
        <p className="mb-6 text-center text-xs tracking-widest2 text-champagne">
          {dict.reviewsNote.title}
        </p>
        <motion.h2
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.8 }}
          className="font-display text-balance text-4xl leading-tight text-warm-white sm:text-6xl"
        >
          {dict.finalCta.title}
        </motion.h2>

        <div className="mt-10 flex flex-wrap items-center justify-center gap-4">
          <a
            href="#plan"
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-transform hover:scale-[1.03]"
          >
            {dict.finalCta.ctaPlan}
          </a>
          <a
            href="#plan"
            className="rounded-full border border-ivory/50 px-7 py-3 text-xs tracking-widest text-ivory hover:border-champagne hover:text-champagne transition-colors"
          >
            {dict.finalCta.ctaQuote}
          </a>
          <a
            href={whatsappLink(locale)}
            target="_blank"
            rel="noopener noreferrer"
            className="rounded-full border border-ivory/50 px-7 py-3 text-xs tracking-widest text-ivory hover:border-champagne hover:text-champagne transition-colors"
          >
            {dict.finalCta.ctaWhatsapp}
          </a>
        </div>
      </div>
    </section>
  );
}

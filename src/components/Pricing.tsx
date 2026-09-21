"use client";

import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";

export default function Pricing({ dict }: { dict: Dictionary }) {
  return (
    <section id="pricing" className="bg-charcoal py-24 lg:py-32">
      <div className="mx-auto max-w-content px-5 text-center lg:px-10">
        <p className="mb-3 text-xs tracking-widest2 text-champagne">{dict.pricing.kicker}</p>
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.7 }}
        >
          <p className="text-sm tracking-widest text-ivory/70">{dict.pricing.title}</p>
          <p className="font-display text-7xl text-champagne sm:text-8xl">{dict.pricing.price}</p>
          <p className="mt-2 text-sm tracking-widest text-ivory/70">{dict.pricing.unit}</p>
        </motion.div>

        <p className="mx-auto mt-6 max-w-md text-sm text-ivory/60">{dict.pricing.note}</p>

        <span className="mt-6 inline-block rounded-full border border-ivory/20 px-5 py-2 text-xs tracking-wide text-ivory/80">
          {dict.pricing.deposit}
        </span>

        <div className="mt-10 flex flex-wrap items-center justify-center gap-4">
          <a
            href="#plan"
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-transform hover:scale-[1.03]"
          >
            {dict.pricing.ctaQuote}
          </a>
          <a
            href="#plan"
            className="rounded-full border border-ivory/40 px-7 py-3 text-xs tracking-widest text-ivory hover:border-champagne hover:text-champagne transition-colors"
          >
            {dict.pricing.ctaDate}
          </a>
        </div>
      </div>
    </section>
  );
}

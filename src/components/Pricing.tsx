"use client";

import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";

export default function Pricing({ dict }: { dict: Dictionary }) {
  return (
    <section id="pricing" className="bg-ivory py-24 lg:py-32">
      <div className="mx-auto max-w-content px-5 text-center lg:px-10">
        <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.pricing.kicker}</p>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.7 }}
          className="mx-auto max-w-md rounded-lg border border-border bg-white px-10 py-14 shadow-[0_10px_40px_rgba(37,35,33,0.08)]"
        >
          <span className="mx-auto mb-6 block h-px w-12 bg-champagne" />
          <p className="text-sm tracking-widest text-warm-grey">{dict.pricing.title}</p>
          <p className="font-display text-7xl text-charcoal sm:text-8xl">{dict.pricing.price}</p>
          <p className="mt-2 text-sm tracking-widest text-warm-grey">{dict.pricing.unit}</p>

          <p className="mx-auto mt-6 max-w-sm text-sm text-warm-grey">{dict.pricing.note}</p>

          <span className="mt-6 inline-block rounded-full border border-champagne/40 bg-champagne-ivory px-5 py-2 text-xs tracking-wide text-charcoal">
            {dict.pricing.deposit}
          </span>
        </motion.div>

        <div className="mt-10 flex flex-wrap items-center justify-center gap-4">
          <a
            href="#plan"
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-all hover:bg-champagne-hover hover:scale-[1.03]"
          >
            {dict.pricing.ctaQuote}
          </a>
          <a
            href="#plan"
            className="rounded-full border border-charcoal/30 px-7 py-3 text-xs tracking-widest text-charcoal hover:border-champagne hover:text-champagne transition-colors"
          >
            {dict.pricing.ctaDate}
          </a>
        </div>
      </div>
    </section>
  );
}

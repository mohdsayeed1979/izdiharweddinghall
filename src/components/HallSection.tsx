"use client";

import Image from "next/image";
import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";

export default function HallSection({ dict }: { dict: Dictionary }) {
  return (
    <section id="hall" className="relative overflow-hidden bg-white py-24 lg:py-32">
      <div className="mx-auto grid max-w-content gap-16 px-5 lg:grid-cols-2 lg:items-center lg:px-10">
        <motion.div
          initial={{ opacity: 0, x: -20 }}
          whileInView={{ opacity: 1, x: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.9, ease: [0.22, 1, 0.36, 1] }}
          className="relative aspect-[3/4] overflow-hidden rounded-sm lg:order-1"
        >
          <Image
            src="/images/optimized/izdihar-venue-02-1024.webp"
            alt="Izdihar Wedding Hall — women's hall seating"
            fill
            sizes="(min-width: 1024px) 50vw, 100vw"
            className="object-cover"
          />
        </motion.div>

        <div className="lg:order-2">
          <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.womensHall.kicker}</p>
          <h2 className="font-display text-4xl text-charcoal sm:text-5xl">{dict.womensHall.title}</h2>
          <p className="mt-5 max-w-md text-warm-grey leading-relaxed">{dict.womensHall.body}</p>

          <div className="mt-10 flex items-center gap-5">
            <span className="font-display text-7xl leading-none text-charcoal sm:text-8xl">
              {dict.womensHall.number}
            </span>
            <span className="h-14 w-px bg-champagne/50" />
            <span className="text-lg tracking-wide text-warm-grey">{dict.womensHall.unit}</span>
          </div>

          <a
            href="#plan"
            className="mt-10 inline-block rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-all hover:bg-champagne-hover hover:scale-[1.03]"
          >
            {dict.womensHall.cta}
          </a>
        </div>
      </div>

      <div className="mx-auto mt-24 grid max-w-content gap-10 px-5 lg:grid-cols-2 lg:items-center lg:px-10">
        <div>
          <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.bridal.kicker}</p>
          <h2 className="font-display text-4xl text-charcoal sm:text-5xl">{dict.bridal.title}</h2>
          <p className="mt-5 max-w-md text-warm-grey leading-relaxed">{dict.bridal.body}</p>
          <span className="mt-6 inline-block rounded-full border border-champagne/50 bg-champagne-ivory px-4 py-2 text-xs tracking-wide text-charcoal">
            {dict.bridal.badge}
          </span>
        </div>
        <motion.div
          initial={{ opacity: 0, scale: 0.97 }}
          whileInView={{ opacity: 1, scale: 1 }}
          viewport={{ once: true }}
          transition={{ duration: 0.9 }}
          className="relative aspect-[4/3] overflow-hidden rounded-sm"
        >
          <Image
            src="/images/optimized/izdihar-venue-04-1024.webp"
            alt="Izdihar Wedding Hall — event space"
            fill
            sizes="(min-width: 1024px) 50vw, 100vw"
            className="object-cover"
          />
        </motion.div>
      </div>
    </section>
  );
}

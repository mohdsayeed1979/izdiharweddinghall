"use client";

import { motion } from "framer-motion";
import { UtensilsCrossed, MoonStar, Car, Sparkles } from "lucide-react";
import type { Dictionary } from "@/lib/dictionaries/en";
import SectionHeading from "./SectionHeading";

export default function FeatureGrid({ dict }: { dict: Dictionary }) {
  return (
    <section id="features" className="bg-ivory py-24 lg:py-32">
      <div className="mx-auto max-w-content px-5 lg:px-10">
        {/* Catering */}
        <SectionHeading kicker={dict.catering.kicker} title={dict.catering.title} body={dict.catering.body} />
        <div className="mt-10 grid gap-4 sm:grid-cols-3">
          {dict.catering.items.map((item, i) => (
            <motion.div
              key={item.label}
              initial={{ opacity: 0, y: 14 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ duration: 0.5, delay: i * 0.08 }}
              className="rounded-md border border-border bg-warm-white p-6 shadow-[0_10px_30px_rgba(37,35,33,0.06)] transition-colors hover:border-champagne/50"
            >
              <UtensilsCrossed className="mb-4 h-6 w-6 text-champagne" strokeWidth={1.4} />
              <p className="font-display text-xl text-charcoal">{item.label}</p>
              <p className="mt-1 text-sm text-warm-grey">{item.desc}</p>
            </motion.div>
          ))}
        </div>

        {/* Prayer + Parking */}
        <div className="mt-16 grid gap-8 sm:grid-cols-2">
          <motion.div
            initial={{ opacity: 0, y: 14 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5 }}
            className="rounded-md border border-border bg-warm-white p-8 shadow-[0_10px_30px_rgba(37,35,33,0.06)]"
          >
            <MoonStar className="mb-4 h-6 w-6 text-champagne" strokeWidth={1.4} />
            <p className="font-display text-2xl text-charcoal">{dict.prayer.title}</p>
            <p className="mt-2 text-sm text-warm-grey">{dict.prayer.body}</p>
          </motion.div>

          <motion.div
            initial={{ opacity: 0, y: 14 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true }}
            transition={{ duration: 0.5, delay: 0.1 }}
            className="rounded-md border border-border bg-warm-white p-8 shadow-[0_10px_30px_rgba(37,35,33,0.06)]"
          >
            <Car className="mb-4 h-6 w-6 text-champagne" strokeWidth={1.4} />
            <p className="font-display text-2xl text-charcoal">{dict.parking.title}</p>
            <p className="mt-2 text-sm text-warm-grey">{dict.parking.body}</p>
            <div className="mt-4 flex flex-wrap gap-2">
              {dict.parking.items.map((item) => (
                <span key={item} className="rounded-full border border-champagne/40 bg-champagne-ivory px-3 py-1 text-xs text-charcoal">
                  {item}
                </span>
              ))}
            </div>
          </motion.div>
        </div>

        {/* Other hospitality features */}
        <div className="mt-16">
          <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.otherFeatures.kicker}</p>
          <h3 className="font-display text-3xl text-charcoal">{dict.otherFeatures.title}</h3>
          <div className="mt-8 flex flex-wrap gap-3">
            {dict.otherFeatures.items.map((item) => (
              <span
                key={item}
                className="rounded-full border border-border bg-warm-white px-4 py-2 text-sm text-warm-grey transition-colors hover:border-champagne hover:text-charcoal"
              >
                {item}
              </span>
            ))}
          </div>
        </div>

        {/* Why Izdihar grid */}
        <div className="mt-24">
          <SectionHeading kicker={dict.whyIzdihar.kicker} title={dict.whyIzdihar.title} align="center" />
          <div className="mt-12 grid gap-px overflow-hidden rounded-md border border-border bg-border sm:grid-cols-2 lg:grid-cols-3">
            {dict.whyIzdihar.features.map((f, i) => (
              <motion.div
                key={f.label}
                initial={{ opacity: 0 }}
                whileInView={{ opacity: 1 }}
                viewport={{ once: true }}
                transition={{ duration: 0.5, delay: i * 0.04 }}
                className="bg-warm-white p-7"
              >
                <Sparkles className="mb-3 h-5 w-5 text-champagne" strokeWidth={1.4} />
                <p className="font-display text-lg text-charcoal">{f.label}</p>
                <p className="mt-1 text-sm text-warm-grey">{f.desc}</p>
              </motion.div>
            ))}
          </div>
        </div>
      </div>
    </section>
  );
}

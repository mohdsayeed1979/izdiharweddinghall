"use client";

import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";
import SectionHeading from "./SectionHeading";

export default function WeddingJourney({ dict }: { dict: Dictionary }) {
  return (
    <section id="weddings" className="bg-champagne-ivory py-24 lg:py-32">
      <div className="mx-auto max-w-content px-5 lg:px-10">
        <SectionHeading kicker={dict.journey.kicker} title={dict.journey.title} align="center" />
        <div className="mt-16 grid gap-8 sm:grid-cols-2 lg:grid-cols-3">
          {dict.journey.steps.map((step, i) => (
            <motion.div
              key={step.label}
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ duration: 0.6, delay: i * 0.08 }}
              className="relative border-t border-champagne/50 pt-6"
            >
              <span className="font-display text-sm text-champagne">0{i + 1}</span>
              <p className="mt-2 font-display text-2xl text-charcoal">{step.label}</p>
              <p className="mt-2 text-sm text-warm-grey leading-relaxed">{step.desc}</p>
            </motion.div>
          ))}
        </div>
      </div>
    </section>
  );
}

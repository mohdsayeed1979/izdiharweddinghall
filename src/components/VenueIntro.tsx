"use client";

import Image from "next/image";
import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";
import SectionHeading from "./SectionHeading";

export default function VenueIntro({ dict }: { dict: Dictionary }) {
  return (
    <section className="bg-warm-black py-24 lg:py-32">
      <div className="mx-auto grid max-w-content gap-14 px-5 lg:grid-cols-2 lg:items-center lg:px-10">
        <div>
          <SectionHeading kicker={dict.experience.kicker} title={dict.experience.title} body={dict.experience.body} />
          <ul className="mt-10 grid grid-cols-2 gap-4">
            {dict.experience.points.map((point, i) => (
              <motion.li
                key={point}
                initial={{ opacity: 0, y: 10 }}
                whileInView={{ opacity: 1, y: 0 }}
                viewport={{ once: true }}
                transition={{ duration: 0.5, delay: i * 0.06 }}
                className="border-t border-ivory/15 pt-3 text-sm text-ivory/80"
              >
                {point}
              </motion.li>
            ))}
          </ul>
        </div>
        <motion.div
          initial={{ opacity: 0, scale: 0.97 }}
          whileInView={{ opacity: 1, scale: 1 }}
          viewport={{ once: true }}
          transition={{ duration: 0.9, ease: [0.22, 1, 0.36, 1] }}
          className="relative aspect-[4/5] overflow-hidden rounded-sm"
        >
          <Image
            src="/images/optimized/izdihar-venue-03-1024.webp"
            alt="Izdihar Wedding Hall — ballroom detail"
            fill
            sizes="(min-width: 1024px) 50vw, 100vw"
            className="object-cover transition-transform duration-[1200ms] hover:scale-105"
          />
        </motion.div>
      </div>
    </section>
  );
}

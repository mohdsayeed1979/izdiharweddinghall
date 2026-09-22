"use client";

import { motion } from "framer-motion";
import { MapPin, Navigation } from "lucide-react";
import type { Dictionary } from "@/lib/dictionaries/en";
import { venue } from "@/lib/data";

export default function MapSection({ dict }: { dict: Dictionary }) {
  const embedSrc =
    "https://www.google.com/maps?q=Holiday+Inn+Riyadh+Izdihar&output=embed";

  return (
    <section id="location" className="bg-ivory py-24 lg:py-32">
      <div className="mx-auto grid max-w-content gap-0 overflow-hidden rounded-lg border border-border shadow-[0_10px_40px_rgba(37,35,33,0.06)] lg:grid-cols-2 lg:px-10">
        <motion.div
          initial={{ opacity: 0, x: -20 }}
          whileInView={{ opacity: 1, x: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.7 }}
          className="flex flex-col justify-center bg-white p-10 lg:p-14"
        >
          <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.location.kicker}</p>
          <h2 className="font-display text-4xl text-charcoal sm:text-5xl">{dict.location.title}</h2>
          <p className="mt-5 max-w-sm text-warm-grey leading-relaxed">{dict.location.body}</p>

          <div className="mt-8 flex items-center gap-2 text-warm-grey">
            <MapPin className="h-5 w-5 text-champagne" strokeWidth={1.4} />
            <span>{venue.location.city}, {venue.location.country}</span>
          </div>

          <div className="mt-8 flex flex-wrap gap-4">
            <a
              href={venue.location.mapUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="rounded-full bg-champagne px-6 py-3 text-xs tracking-widest text-charcoal transition-all hover:bg-champagne-hover hover:scale-[1.03]"
            >
              {dict.location.openMaps}
            </a>
            <a
              href={venue.location.mapUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-2 rounded-full border border-charcoal/30 px-6 py-3 text-xs tracking-widest text-charcoal hover:border-champagne hover:text-champagne transition-colors"
            >
              <Navigation className="h-3.5 w-3.5" strokeWidth={1.6} />
              {dict.location.directions}
            </a>
          </div>
        </motion.div>

        <div className="relative min-h-[360px]">
          <iframe
            title="Izdihar Wedding Hall location"
            src={embedSrc}
            loading="lazy"
            referrerPolicy="no-referrer-when-downgrade"
            className="absolute inset-0 h-full w-full"
          />
        </div>
      </div>
    </section>
  );
}

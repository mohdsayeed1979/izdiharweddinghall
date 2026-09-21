"use client";

import { motion } from "framer-motion";
import { MapPin, Navigation } from "lucide-react";
import type { Dictionary } from "@/lib/dictionaries/en";
import { venue } from "@/lib/data";

export default function MapSection({ dict }: { dict: Dictionary }) {
  const embedSrc =
    "https://www.google.com/maps?q=Holiday+Inn+Riyadh+Izdihar&output=embed";

  return (
    <section id="location" className="bg-warm-black py-24 lg:py-32">
      <div className="mx-auto grid max-w-content gap-0 overflow-hidden rounded-sm border border-ivory/10 lg:grid-cols-2 lg:px-10">
        <motion.div
          initial={{ opacity: 0, x: -20 }}
          whileInView={{ opacity: 1, x: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.7 }}
          className="flex flex-col justify-center bg-charcoal p-10 lg:p-14"
        >
          <p className="mb-3 text-xs tracking-widest2 text-champagne">{dict.location.kicker}</p>
          <h2 className="font-display text-4xl text-warm-white sm:text-5xl">{dict.location.title}</h2>
          <p className="mt-5 max-w-sm text-ivory/75 leading-relaxed">{dict.location.body}</p>

          <div className="mt-8 flex items-center gap-2 text-ivory/70">
            <MapPin className="h-5 w-5 text-champagne" strokeWidth={1.4} />
            <span>{venue.location.city}, {venue.location.country}</span>
          </div>

          <div className="mt-8 flex flex-wrap gap-4">
            <a
              href={venue.location.mapUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="rounded-full bg-champagne px-6 py-3 text-xs tracking-widest text-charcoal transition-transform hover:scale-[1.03]"
            >
              {dict.location.openMaps}
            </a>
            <a
              href={venue.location.mapUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-2 rounded-full border border-ivory/40 px-6 py-3 text-xs tracking-widest text-ivory hover:border-champagne hover:text-champagne transition-colors"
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
            className="absolute inset-0 h-full w-full grayscale"
          />
        </div>
      </div>
    </section>
  );
}

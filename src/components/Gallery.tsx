"use client";

import { useState } from "react";
import Image from "next/image";
import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";
import { galleryItems } from "@/lib/data";
import GalleryLightbox from "./GalleryLightbox";

const spanPattern = [
  "sm:col-span-2 sm:row-span-2",
  "sm:col-span-1 sm:row-span-1",
  "sm:col-span-1 sm:row-span-1",
  "sm:col-span-1 sm:row-span-1",
  "sm:col-span-1 sm:row-span-1",
  "sm:col-span-2 sm:row-span-1",
  "sm:col-span-1 sm:row-span-1",
  "sm:col-span-1 sm:row-span-1",
  "sm:col-span-1 sm:row-span-1",
];

export default function Gallery({ dict, locale }: { dict: Dictionary; locale: string }) {
  const [openIndex, setOpenIndex] = useState<number | null>(null);
  const isAr = locale === "ar";

  return (
    <section id="gallery" className="bg-ivory py-24 lg:py-32">
      <div className="mx-auto max-w-content px-5 lg:px-10">
        <div className="mb-12 flex flex-col items-start justify-between gap-4 sm:flex-row sm:items-end">
          <div>
            <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.gallery.kicker}</p>
            <h2 className="font-display text-4xl text-charcoal sm:text-5xl">{dict.gallery.title}</h2>
          </div>
          <p className="max-w-xs text-sm text-warm-grey">{dict.gallery.body}</p>
        </div>

        <div className="grid auto-rows-[180px] grid-cols-2 gap-3 sm:grid-cols-3 sm:auto-rows-[220px]">
          {galleryItems.map((item, i) => (
            <motion.button
              key={item.id}
              initial={{ opacity: 0, y: 20 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true, margin: "-40px" }}
              transition={{ duration: 0.5, delay: (i % 6) * 0.06 }}
              onClick={() => setOpenIndex(i)}
              className={`group relative overflow-hidden rounded-sm ${spanPattern[i] ?? ""}`}
            >
              <Image
                src={`/images/optimized/${item.file}-768.webp`}
                alt={isAr ? item.altAr : item.altEn}
                fill
                sizes="(min-width: 640px) 33vw, 50vw"
                className="object-cover transition-transform duration-700 group-hover:scale-110"
              />
              <div className="absolute inset-0 bg-charcoal/0 transition-colors group-hover:bg-charcoal/20" />
              <span className="absolute bottom-3 left-3 text-xs tracking-widest text-ivory/0 transition-colors group-hover:text-ivory/90">
                {String(i + 1).padStart(2, "0")} / {String(galleryItems.length).padStart(2, "0")}
              </span>
            </motion.button>
          ))}
        </div>
      </div>

      {openIndex !== null && (
        <GalleryLightbox
          items={galleryItems}
          index={openIndex}
          locale={locale}
          onClose={() => setOpenIndex(null)}
          onNavigate={setOpenIndex}
        />
      )}
    </section>
  );
}

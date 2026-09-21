"use client";

import { useCallback, useEffect } from "react";
import Image from "next/image";
import { AnimatePresence, motion } from "framer-motion";
import { X, ChevronLeft, ChevronRight } from "lucide-react";
import type { GalleryItem } from "@/lib/data";

export default function GalleryLightbox({
  items,
  index,
  locale,
  onClose,
  onNavigate,
}: {
  items: GalleryItem[];
  index: number;
  locale: string;
  onClose: () => void;
  onNavigate: (index: number) => void;
}) {
  const isAr = locale === "ar";

  const next = useCallback(
    () => onNavigate((index + 1) % items.length),
    [index, items.length, onNavigate]
  );
  const prev = useCallback(
    () => onNavigate((index - 1 + items.length) % items.length),
    [index, items.length, onNavigate]
  );

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") onClose();
      if (e.key === "ArrowRight") (isAr ? prev() : next());
      if (e.key === "ArrowLeft") (isAr ? next() : prev());
    };
    window.addEventListener("keydown", onKey);
    document.body.style.overflow = "hidden";
    return () => {
      window.removeEventListener("keydown", onKey);
      document.body.style.overflow = "";
    };
  }, [onClose, next, prev, isAr]);

  const item = items[index];

  return (
    <AnimatePresence>
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        exit={{ opacity: 0 }}
        className="fixed inset-0 z-[60] flex items-center justify-center bg-charcoal/97 backdrop-blur-sm"
      >
        <button
          aria-label="Close"
          onClick={onClose}
          className="absolute right-6 top-6 z-10 text-ivory/70 hover:text-champagne transition-colors"
        >
          <X className="h-7 w-7" strokeWidth={1.3} />
        </button>

        <button
          aria-label="Previous"
          onClick={prev}
          className="absolute left-4 z-10 rounded-full p-2 text-ivory/60 hover:text-champagne transition-colors sm:left-8"
        >
          <ChevronLeft className="h-9 w-9" strokeWidth={1.1} />
        </button>
        <button
          aria-label="Next"
          onClick={next}
          className="absolute right-4 z-10 rounded-full p-2 text-ivory/60 hover:text-champagne transition-colors sm:right-8"
        >
          <ChevronRight className="h-9 w-9" strokeWidth={1.1} />
        </button>

        <motion.div
          key={item.id}
          initial={{ opacity: 0, scale: 0.97 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ duration: 0.4, ease: [0.22, 1, 0.36, 1] }}
          className="relative mx-6 aspect-[4/3] w-full max-w-4xl"
        >
          <Image
            src={`/images/optimized/${item.file}-1440.webp`}
            alt={isAr ? item.altAr : item.altEn}
            fill
            sizes="(min-width: 1024px) 900px, 90vw"
            className="object-contain"
          />
        </motion.div>

        <div className="absolute bottom-8 text-xs tracking-widest text-ivory/60">
          {String(index + 1).padStart(2, "0")} / {String(items.length).padStart(2, "0")}
        </div>
      </motion.div>
    </AnimatePresence>
  );
}

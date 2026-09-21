"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import { Plus } from "lucide-react";
import type { Dictionary } from "@/lib/dictionaries/en";
import SectionHeading from "./SectionHeading";

export default function FAQ({ dict }: { dict: Dictionary }) {
  const [open, setOpen] = useState<number | null>(0);

  return (
    <section id="faq" className="bg-charcoal py-24 lg:py-32">
      <div className="mx-auto max-w-3xl px-5 lg:px-10">
        <SectionHeading kicker={dict.faq.kicker} title={dict.faq.title} align="center" />
        <div className="mt-12 divide-y divide-ivory/10 border-t border-ivory/10">
          {dict.faq.items.map((item, i) => (
            <div key={item.q}>
              <button
                onClick={() => setOpen(open === i ? null : i)}
                className="flex w-full items-center justify-between gap-4 py-5 text-left"
              >
                <span className="font-display text-lg text-warm-white">{item.q}</span>
                <Plus
                  className={`h-4 w-4 shrink-0 text-champagne transition-transform ${
                    open === i ? "rotate-45" : ""
                  }`}
                  strokeWidth={1.6}
                />
              </button>
              {open === i && (
                <motion.p
                  initial={{ opacity: 0, height: 0 }}
                  animate={{ opacity: 1, height: "auto" }}
                  exit={{ opacity: 0, height: 0 }}
                  className="overflow-hidden pb-5 text-sm text-ivory/70 leading-relaxed"
                >
                  {item.a}
                </motion.p>
              )}
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}

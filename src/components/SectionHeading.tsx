"use client";

import { motion } from "framer-motion";

export default function SectionHeading({
  kicker,
  title,
  body,
  align = "left",
}: {
  kicker?: string;
  title: string;
  body?: string;
  align?: "left" | "center";
}) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 24 }}
      whileInView={{ opacity: 1, y: 0 }}
      viewport={{ once: true, margin: "-80px" }}
      transition={{ duration: 0.8, ease: [0.22, 1, 0.36, 1] }}
      className={align === "center" ? "mx-auto max-w-2xl text-center" : "max-w-2xl"}
    >
      {kicker && (
        <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{kicker}</p>
      )}
      <h2 className="font-display text-balance text-4xl leading-tight text-charcoal sm:text-5xl">
        {title}
      </h2>
      {body && <p className="mt-5 text-warm-grey leading-relaxed">{body}</p>}
    </motion.div>
  );
}

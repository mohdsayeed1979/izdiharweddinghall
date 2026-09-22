"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

export default function LanguageSwitcher({
  locale,
  theme = "light",
}: {
  locale: string;
  theme?: "light" | "dark";
}) {
  const pathname = usePathname() || "/";
  const segments = pathname.split("/");
  segments[1] = locale === "en" ? "ar" : "en";
  const target = segments.join("/") || "/";

  return (
    <Link
      href={target}
      className={`gold-line text-sm tracking-widest transition-colors hover:text-champagne ${
        theme === "dark" ? "text-white/80" : "text-charcoal/80"
      }`}
    >
      {locale === "en" ? "العربية" : "EN"}
    </Link>
  );
}

"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

export default function LanguageSwitcher({ locale }: { locale: string }) {
  const pathname = usePathname() || "/";
  const segments = pathname.split("/");
  segments[1] = locale === "en" ? "ar" : "en";
  const target = segments.join("/") || "/";

  return (
    <Link
      href={target}
      className="text-sm tracking-widest text-ivory/80 hover:text-champagne transition-colors gold-line"
    >
      {locale === "en" ? "العربية" : "EN"}
    </Link>
  );
}

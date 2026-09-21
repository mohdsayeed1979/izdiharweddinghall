"use client";

import { Phone, MessageCircle, MapPin, Sparkles } from "lucide-react";
import type { Dictionary } from "@/lib/dictionaries/en";
import { venue, whatsappLink } from "@/lib/data";

export default function MobileActionBar({ dict, locale }: { dict: Dictionary; locale: string }) {
  const items = [
    { icon: Phone, label: dict.mobileBar.call, href: `tel:${venue.contact.phone}` },
    { icon: MessageCircle, label: dict.mobileBar.whatsapp, href: whatsappLink(locale) },
    { icon: MapPin, label: dict.mobileBar.map, href: venue.location.mapUrl },
    { icon: Sparkles, label: dict.mobileBar.quote, href: `/${locale}#plan` },
  ];

  return (
    <div className="fixed inset-x-0 bottom-0 z-30 flex border-t border-ivory/10 bg-charcoal/95 backdrop-blur-md lg:hidden">
      {items.map((item) => (
        <a
          key={item.label}
          href={item.href}
          target={item.href.startsWith("http") ? "_blank" : undefined}
          rel={item.href.startsWith("http") ? "noopener noreferrer" : undefined}
          className="flex flex-1 flex-col items-center gap-1 py-3 text-ivory/75 active:text-champagne"
        >
          <item.icon className="h-5 w-5" strokeWidth={1.5} />
          <span className="text-[10px] tracking-wide">{item.label}</span>
        </a>
      ))}
    </div>
  );
}

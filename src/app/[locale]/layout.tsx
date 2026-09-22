import type { Metadata } from "next";
import { Cormorant_Garamond, Inter, Noto_Kufi_Arabic } from "next/font/google";
import type { ReactNode } from "react";
import "../globals.css";
import { getDictionary } from "@/lib/i18n";
import { venue } from "@/lib/data";
import Chatbot from "@/components/Chatbot";
import MobileActionBar from "@/components/MobileActionBar";

const cormorant = Cormorant_Garamond({
  subsets: ["latin"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-display",
  display: "swap",
});

const inter = Inter({
  subsets: ["latin"],
  variable: "--font-sans",
  display: "swap",
});

const notoKufi = Noto_Kufi_Arabic({
  subsets: ["arabic"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-arabic",
  display: "swap",
});

const SITE_URL = process.env.NEXT_PUBLIC_SITE_URL || "https://izdiharweddinghall.com";

export function generateStaticParams() {
  return [{ locale: "en" }, { locale: "ar" }];
}

export async function generateMetadata({
  params,
}: {
  params: { locale: string };
}): Promise<Metadata> {
  const dict = getDictionary(params.locale);
  const path = params.locale === "en" ? "/en" : "/ar";
  return {
    metadataBase: new URL(SITE_URL),
    title: dict.meta.title,
    description: dict.meta.description,
    alternates: {
      canonical: path,
      languages: {
        "en-SA": "/en",
        "ar-SA": "/ar",
      },
    },
    openGraph: {
      title: dict.meta.title,
      description: dict.meta.description,
      url: path,
      siteName: "Izdihar Wedding Hall",
      locale: params.locale === "ar" ? "ar_SA" : "en_SA",
      type: "website",
      images: ["/images/optimized/izdihar-venue-01-1920.webp"],
    },
    twitter: {
      card: "summary_large_image",
      title: dict.meta.title,
      description: dict.meta.description,
      images: ["/images/optimized/izdihar-venue-01-1920.webp"],
    },
  };
}

export default function LocaleLayout({
  children,
  params,
}: {
  children: ReactNode;
  params: { locale: string };
}) {
  const dict = getDictionary(params.locale);
  const isAr = params.locale === "ar";

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "EventVenue",
    name: "Izdihar Wedding Hall",
    alternateName: "Holiday Inn Riyadh - Izdihar",
    description: dict.meta.description,
    address: {
      "@type": "PostalAddress",
      addressLocality: "Riyadh",
      addressCountry: "SA",
    },
    telephone: venue.contact.phone,
    email: venue.contact.email,
    priceRange: "SAR 350+",
    url: `${SITE_URL}/${params.locale}`,
  };

  return (
    <html lang={params.locale} dir={dict.dir}>
      <body
        className={`${cormorant.variable} ${inter.variable} ${notoKufi.variable} ${
          isAr ? "font-arabic" : "font-sans"
        } bg-ivory text-charcoal antialiased`}
      >
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
        />
        {children}
        <Chatbot dict={dict} locale={params.locale} />
        <MobileActionBar dict={dict} locale={params.locale} />
      </body>
    </html>
  );
}

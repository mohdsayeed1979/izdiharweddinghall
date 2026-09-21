import type { Metadata } from "next";
import { getDictionary } from "@/lib/i18n";
import Navbar from "@/components/Navbar";
import Gallery from "@/components/Gallery";
import Footer from "@/components/Footer";

export async function generateMetadata({
  params,
}: {
  params: { locale: string };
}): Promise<Metadata> {
  const dict = getDictionary(params.locale);
  return {
    title: `${dict.gallery.title} | Izdihar Wedding Hall`,
    description: dict.gallery.body,
  };
}

export default function GalleryPage({ params }: { params: { locale: string } }) {
  const dict = getDictionary(params.locale);
  const locale = params.locale;

  return (
    <>
      <Navbar dict={dict} locale={locale} />
      <main className="pt-24">
        <Gallery dict={dict} locale={locale} />
      </main>
      <Footer dict={dict} locale={locale} />
    </>
  );
}

import { getDictionary } from "@/lib/i18n";
import Navbar from "@/components/Navbar";
import Hero from "@/components/Hero";
import VenueIntro from "@/components/VenueIntro";
import HallSection from "@/components/HallSection";
import FeatureGrid from "@/components/FeatureGrid";
import WeddingJourney from "@/components/WeddingJourney";
import Gallery from "@/components/Gallery";
import Pricing from "@/components/Pricing";
import WeddingPlanner from "@/components/WeddingPlanner";
import MapSection from "@/components/MapSection";
import FAQ from "@/components/FAQ";
import FinalCta from "@/components/FinalCta";
import Footer from "@/components/Footer";

export default function HomePage({ params }: { params: { locale: string } }) {
  const dict = getDictionary(params.locale);
  const locale = params.locale;

  return (
    <>
      <Navbar dict={dict} locale={locale} />
      <main>
        <Hero dict={dict} locale={locale} />
        <VenueIntro dict={dict} />
        <HallSection dict={dict} />
        <FeatureGrid dict={dict} />
        <WeddingJourney dict={dict} />
        <Gallery dict={dict} locale={locale} />

        <section id="plan" className="bg-champagne-ivory py-24 lg:py-32">
          <div className="mx-auto max-w-content px-5 lg:px-10">
            <div className="mb-14 text-center">
              <p className="mb-3 text-xs font-semibold tracking-widest2 text-champagne">{dict.planner.kicker}</p>
              <h2 className="font-display text-4xl text-charcoal sm:text-5xl">{dict.planner.title}</h2>
            </div>
            <WeddingPlanner dict={dict} locale={locale} />
          </div>
        </section>

        <Pricing dict={dict} />
        <MapSection dict={dict} />
        <FAQ dict={dict} />
        <FinalCta dict={dict} locale={locale} />
      </main>
      <Footer dict={dict} locale={locale} />
    </>
  );
}

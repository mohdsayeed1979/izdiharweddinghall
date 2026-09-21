import izdihar from "../../data/izdihar.json";
import gallery from "../../data/gallery.json";

export type IzdiharData = typeof izdihar;
export type GalleryItem = {
  id: string;
  file: string;
  altEn: string;
  altAr: string;
};

export const venue: IzdiharData = izdihar;
export const galleryItems: GalleryItem[] = gallery;

export function whatsappLink(locale: string, prefill?: string) {
  const message =
    prefill ??
    (locale === "ar"
      ? "السلام عليكم، أرغب في الاستفسار عن قاعة الازدهار للأفراح والمناسبات."
      : "Hello, I would like to inquire about Izdihar Wedding Hall.");
  return `${venue.contact.whatsappUrl}?text=${encodeURIComponent(message)}`;
}

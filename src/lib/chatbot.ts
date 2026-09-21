import { venue } from "./data";

type Rule = {
  keywords: string[];
  answerEn: string;
  answerAr: string;
};

const rules: Rule[] = [
  {
    keywords: ["capacity", "guests", "how many", "women", "hall size", "عدد", "سعة", "تستوعب"],
    answerEn: `The women's hall accommodates ${venue.capacity.womenHall} guests.`,
    answerAr: `تستوعب القاعة النسائية ${venue.capacity.womenHall} ضيفة.`,
  },
  {
    keywords: ["price", "cost", "starting", "سعر", "التكلفة", "يبدأ"],
    answerEn: `Starting from SAR ${venue.pricing.startingPriceSAR} per guest. This is a starting price — final pricing depends on your celebration details.`,
    answerAr: `يبدأ السعر من ${venue.pricing.startingPriceSAR} ريال للضيف. هذا سعر ابتدائي، ويعتمد السعر النهائي على تفاصيل احتفالكم.`,
  },
  {
    keywords: ["deposit", "دفعة", "عربون"],
    answerEn: `A booking deposit of ${venue.pricing.bookingDepositPercent}% is required to secure your date.`,
    answerAr: `يلزم دفع عربون حجز بنسبة ${venue.pricing.bookingDepositPercent}٪ لتأكيد التاريخ.`,
  },
  {
    keywords: ["bridal", "suite", "عروس", "جناح"],
    answerEn: "Yes, a bridal suite is available on site for the bride.",
    answerAr: "نعم، يتوفر جناح خاص للعروس داخل المكان.",
  },
  {
    keywords: ["external catering", "outside food", "own caterer", "طعام خارجي", "خارجية"],
    answerEn: "Yes, external catering is allowed. You're welcome to bring your own caterer.",
    answerAr: "نعم، يُسمح بإحضار خدمة طعام خارجية.",
  },
  {
    keywords: ["catering", "food", "menu", "طعام", "أكل", "بوفيه"],
    answerEn: "In-house catering is available, and external catering is also allowed. All catering is halal certified.",
    answerAr: "تتوفر خدمة طعام داخلية، ويُسمح أيضًا بإحضار خدمة طعام خارجية. جميع خدمات الطعام حاصلة على اعتماد حلال.",
  },
  {
    keywords: ["halal", "حلال"],
    answerEn: "Yes, the venue's catering is halal certified.",
    answerAr: "نعم، خدمات الطعام في المكان حاصلة على اعتماد حلال.",
  },
  {
    keywords: ["prayer", "musala", "salah", "مصلى", "صلاة"],
    answerEn: "Yes, a prayer room / musala is available on site.",
    answerAr: "نعم، يتوفر مصلى داخل المكان.",
  },
  {
    keywords: ["valet", "صف السيارات"],
    answerEn: "Yes, valet parking is available.",
    answerAr: "نعم، تتوفر خدمة صف السيارات.",
  },
  {
    keywords: ["parking", "car", "مواقف", "سيارة"],
    answerEn: "Yes, both valet parking and private parking are available on site.",
    answerAr: "نعم، تتوفر خدمة صف السيارات ومواقف خاصة داخل الموقع.",
  },
  {
    keywords: ["quote", "pricing request", "عرض سعر"],
    answerEn: 'You can request a wedding quote using the "Request Your Wedding Quote" form on this page, or via WhatsApp.',
    answerAr: "يمكنكم طلب عرض سعر لزفافكم عبر نموذج \"اطلبوا عرض سعر زفافكم\" في الصفحة، أو عبر واتساب.",
  },
  {
    keywords: ["check my date", "availability", "date request", "تحقق من موعد", "التوفر", "التاريخ"],
    answerEn: 'You can request availability using the "Check Your Date" form, and our team will confirm with you directly.',
    answerAr: "يمكنكم طلب التحقق من التوفر عبر نموذج \"تحقق من موعدكم\"، وسيؤكد فريقنا معكم مباشرة.",
  },
  {
    keywords: ["where", "location", "address", "riyadh", "أين", "الموقع", "العنوان"],
    answerEn: `Izdihar Wedding Hall is located in ${venue.location.city}, ${venue.location.country}.`,
    answerAr: `تقع قاعة الازدهار للأفراح في ${venue.location.cityAr}، ${venue.location.countryAr}.`,
  },
  {
    keywords: ["contact", "coordinator", "phone", "email", "whatsapp", "تواصل", "منسق", "جوال", "بريد"],
    answerEn: `You can reach our event coordinator via WhatsApp (${venue.contact.whatsapp}), phone, or email at ${venue.contact.email}.`,
    answerAr: `يمكنكم التواصل مع منسق المناسبات عبر واتساب (${venue.contact.whatsapp})، أو الهاتف، أو البريد الإلكتروني ${venue.contact.email}.`,
  },
  {
    keywords: ["accommodation", "room", "stay", "إقامة", "غرف"],
    answerEn: "Yes, room accommodation is available on site.",
    answerAr: "نعم، تتوفر غرف إقامة داخل المكان.",
  },
];

export function answerQuestion(question: string, locale: string): string | null {
  const q = question.toLowerCase();
  for (const rule of rules) {
    if (rule.keywords.some((k) => q.includes(k.toLowerCase()))) {
      return locale === "ar" ? rule.answerAr : rule.answerEn;
    }
  }
  return null;
}

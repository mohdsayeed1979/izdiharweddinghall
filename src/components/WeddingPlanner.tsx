"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import type { Dictionary } from "@/lib/dictionaries/en";

type FormState = {
  eventType: string;
  date: string;
  guests: string;
  message: string;
  name: string;
  phone: string;
  email: string;
};

const initialState: FormState = {
  eventType: "",
  date: "",
  guests: "",
  message: "",
  name: "",
  phone: "",
  email: "",
};

export default function WeddingPlanner({ dict, locale }: { dict: Dictionary; locale: string }) {
  const [step, setStep] = useState(1);
  const [form, setForm] = useState<FormState>(initialState);
  const [status, setStatus] = useState<"idle" | "submitting" | "success" | "error">("idle");

  const update = (field: keyof FormState, value: string) =>
    setForm((f) => ({ ...f, [field]: value }));

  const submit = async () => {
    setStatus("submitting");
    try {
      const res = await fetch("/api/inquiries", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ ...form, language: locale, source: "wedding-planner" }),
      });
      if (!res.ok) throw new Error("failed");
      setStatus("success");
    } catch {
      setStatus("error");
    }
  };

  if (status === "success") {
    return (
      <div className="mx-auto max-w-md rounded-lg border border-champagne/30 bg-white p-10 text-center shadow-[0_10px_40px_rgba(37,35,33,0.08)]">
        <p className="font-display text-2xl text-champagne">{dict.planner.summaryTitle}</p>
        <p className="mt-4 text-warm-grey">{dict.planner.success}</p>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-xl rounded-lg border border-border bg-white p-8 shadow-[0_10px_40px_rgba(37,35,33,0.06)] sm:p-10">
      <div className="mb-8 flex gap-2">
        {[1, 2, 3, 4, 5].map((s) => (
          <div
            key={s}
            className={`h-1 flex-1 rounded-full transition-colors ${
              s <= step ? "bg-champagne" : "bg-border"
            }`}
          />
        ))}
      </div>

      <motion.div key={step} initial={{ opacity: 0, x: 12 }} animate={{ opacity: 1, x: 0 }} transition={{ duration: 0.4 }}>
        {step === 1 && (
          <div>
            <p className="mb-4 font-display text-2xl text-charcoal">{dict.planner.step1}</p>
            <div className="grid grid-cols-2 gap-3">
              {dict.planner.options.map((opt) => (
                <button
                  key={opt}
                  onClick={() => update("eventType", opt)}
                  className={`rounded-md border px-4 py-3 text-sm transition-colors ${
                    form.eventType === opt
                      ? "border-champagne bg-champagne-ivory text-charcoal"
                      : "border-border text-warm-grey hover:border-champagne/50"
                  }`}
                >
                  {opt}
                </button>
              ))}
            </div>
          </div>
        )}

        {step === 2 && (
          <div>
            <label className="mb-3 block font-display text-2xl text-charcoal">{dict.planner.step2}</label>
            <input
              type="date"
              value={form.date}
              onChange={(e) => update("date", e.target.value)}
              className="w-full rounded-md border border-border bg-white px-4 py-3 text-charcoal outline-none focus:border-champagne"
            />
          </div>
        )}

        {step === 3 && (
          <div>
            <label className="mb-3 block font-display text-2xl text-charcoal">{dict.planner.step3}</label>
            <input
              type="number"
              min={1}
              value={form.guests}
              onChange={(e) => update("guests", e.target.value)}
              placeholder={dict.planner.fields.guests}
              className="w-full rounded-md border border-border bg-white px-4 py-3 text-charcoal outline-none placeholder:text-warm-grey/70 focus:border-champagne"
            />
          </div>
        )}

        {step === 4 && (
          <div>
            <label className="mb-3 block font-display text-2xl text-charcoal">{dict.planner.step4}</label>
            <textarea
              value={form.message}
              onChange={(e) => update("message", e.target.value)}
              rows={4}
              placeholder={dict.planner.fields.message}
              className="w-full rounded-md border border-border bg-white px-4 py-3 text-charcoal outline-none placeholder:text-warm-grey/70 focus:border-champagne"
            />
          </div>
        )}

        {step === 5 && (
          <div className="space-y-3">
            <label className="mb-1 block font-display text-2xl text-charcoal">{dict.planner.step5}</label>
            <input
              value={form.name}
              onChange={(e) => update("name", e.target.value)}
              placeholder={dict.planner.fields.name}
              className="w-full rounded-md border border-border bg-white px-4 py-3 text-charcoal outline-none placeholder:text-warm-grey/70 focus:border-champagne"
            />
            <input
              value={form.phone}
              onChange={(e) => update("phone", e.target.value)}
              placeholder={dict.planner.fields.phone}
              className="w-full rounded-md border border-border bg-white px-4 py-3 text-charcoal outline-none placeholder:text-warm-grey/70 focus:border-champagne"
            />
            <input
              value={form.email}
              onChange={(e) => update("email", e.target.value)}
              placeholder={dict.planner.fields.email}
              type="email"
              className="w-full rounded-md border border-border bg-white px-4 py-3 text-charcoal outline-none placeholder:text-warm-grey/70 focus:border-champagne"
            />
          </div>
        )}
      </motion.div>

      {status === "error" && (
        <p className="mt-4 text-sm text-red-500">Something went wrong. Please try WhatsApp instead.</p>
      )}

      <div className="mt-8 flex items-center justify-between">
        <button
          onClick={() => setStep((s) => Math.max(1, s - 1))}
          className={`text-xs tracking-widest text-warm-grey hover:text-champagne ${step === 1 ? "invisible" : ""}`}
        >
          ←
        </button>
        {step < 5 ? (
          <button
            onClick={() => setStep((s) => Math.min(5, s + 1))}
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-all hover:bg-champagne-hover hover:scale-[1.03]"
          >
            →
          </button>
        ) : (
          <button
            onClick={submit}
            disabled={status === "submitting" || !form.name || !form.phone}
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-all hover:bg-champagne-hover hover:scale-[1.03] disabled:opacity-50"
          >
            {status === "submitting" ? "..." : dict.planner.submit}
          </button>
        )}
      </div>
    </div>
  );
}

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
      <div className="mx-auto max-w-md rounded-sm border border-champagne/30 bg-warm-black p-10 text-center">
        <p className="font-display text-2xl text-champagne">{dict.planner.summaryTitle}</p>
        <p className="mt-4 text-ivory/75">{dict.planner.success}</p>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-xl rounded-sm border border-ivory/10 bg-warm-black p-8 sm:p-10">
      <div className="mb-8 flex gap-2">
        {[1, 2, 3, 4, 5].map((s) => (
          <div
            key={s}
            className={`h-1 flex-1 rounded-full transition-colors ${
              s <= step ? "bg-champagne" : "bg-ivory/15"
            }`}
          />
        ))}
      </div>

      <motion.div key={step} initial={{ opacity: 0, x: 12 }} animate={{ opacity: 1, x: 0 }} transition={{ duration: 0.4 }}>
        {step === 1 && (
          <div>
            <p className="mb-4 font-display text-2xl text-warm-white">{dict.planner.step1}</p>
            <div className="grid grid-cols-2 gap-3">
              {dict.planner.options.map((opt) => (
                <button
                  key={opt}
                  onClick={() => update("eventType", opt)}
                  className={`rounded-sm border px-4 py-3 text-sm transition-colors ${
                    form.eventType === opt
                      ? "border-champagne bg-champagne/10 text-champagne"
                      : "border-ivory/15 text-ivory/75 hover:border-champagne/40"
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
            <label className="mb-3 block font-display text-2xl text-warm-white">{dict.planner.step2}</label>
            <input
              type="date"
              value={form.date}
              onChange={(e) => update("date", e.target.value)}
              className="w-full rounded-sm border border-ivory/20 bg-transparent px-4 py-3 text-ivory outline-none focus:border-champagne"
            />
          </div>
        )}

        {step === 3 && (
          <div>
            <label className="mb-3 block font-display text-2xl text-warm-white">{dict.planner.step3}</label>
            <input
              type="number"
              min={1}
              value={form.guests}
              onChange={(e) => update("guests", e.target.value)}
              placeholder={dict.planner.fields.guests}
              className="w-full rounded-sm border border-ivory/20 bg-transparent px-4 py-3 text-ivory outline-none placeholder:text-ivory/40 focus:border-champagne"
            />
          </div>
        )}

        {step === 4 && (
          <div>
            <label className="mb-3 block font-display text-2xl text-warm-white">{dict.planner.step4}</label>
            <textarea
              value={form.message}
              onChange={(e) => update("message", e.target.value)}
              rows={4}
              placeholder={dict.planner.fields.message}
              className="w-full rounded-sm border border-ivory/20 bg-transparent px-4 py-3 text-ivory outline-none placeholder:text-ivory/40 focus:border-champagne"
            />
          </div>
        )}

        {step === 5 && (
          <div className="space-y-3">
            <label className="mb-1 block font-display text-2xl text-warm-white">{dict.planner.step5}</label>
            <input
              value={form.name}
              onChange={(e) => update("name", e.target.value)}
              placeholder={dict.planner.fields.name}
              className="w-full rounded-sm border border-ivory/20 bg-transparent px-4 py-3 text-ivory outline-none placeholder:text-ivory/40 focus:border-champagne"
            />
            <input
              value={form.phone}
              onChange={(e) => update("phone", e.target.value)}
              placeholder={dict.planner.fields.phone}
              className="w-full rounded-sm border border-ivory/20 bg-transparent px-4 py-3 text-ivory outline-none placeholder:text-ivory/40 focus:border-champagne"
            />
            <input
              value={form.email}
              onChange={(e) => update("email", e.target.value)}
              placeholder={dict.planner.fields.email}
              type="email"
              className="w-full rounded-sm border border-ivory/20 bg-transparent px-4 py-3 text-ivory outline-none placeholder:text-ivory/40 focus:border-champagne"
            />
          </div>
        )}
      </motion.div>

      {status === "error" && (
        <p className="mt-4 text-sm text-red-400">Something went wrong. Please try WhatsApp instead.</p>
      )}

      <div className="mt-8 flex items-center justify-between">
        <button
          onClick={() => setStep((s) => Math.max(1, s - 1))}
          className={`text-xs tracking-widest text-ivory/60 hover:text-champagne ${step === 1 ? "invisible" : ""}`}
        >
          ←
        </button>
        {step < 5 ? (
          <button
            onClick={() => setStep((s) => Math.min(5, s + 1))}
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-transform hover:scale-[1.03]"
          >
            →
          </button>
        ) : (
          <button
            onClick={submit}
            disabled={status === "submitting" || !form.name || !form.phone}
            className="rounded-full bg-champagne px-7 py-3 text-xs tracking-widest text-charcoal transition-transform hover:scale-[1.03] disabled:opacity-50"
          >
            {status === "submitting" ? "..." : dict.planner.submit}
          </button>
        )}
      </div>
    </div>
  );
}

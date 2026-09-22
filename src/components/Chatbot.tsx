"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Sparkles, X, Send } from "lucide-react";
import type { Dictionary } from "@/lib/dictionaries/en";
import { answerQuestion } from "@/lib/chatbot";
import { whatsappLink } from "@/lib/data";

type Message = { role: "user" | "bot"; text: string };

export default function Chatbot({ dict, locale }: { dict: Dictionary; locale: string }) {
  const [open, setOpen] = useState(false);
  const [input, setInput] = useState("");
  const [messages, setMessages] = useState<Message[]>([
    { role: "bot", text: dict.concierge.subtitle },
  ]);
  const [showFallback, setShowFallback] = useState(false);

  const send = (text: string) => {
    if (!text.trim()) return;
    const answer = answerQuestion(text, locale);
    setMessages((m) => [
      ...m,
      { role: "user", text },
      { role: "bot", text: answer ?? dict.concierge.fallback },
    ]);
    setShowFallback(!answer);
    setInput("");
  };

  return (
    <>
      <button
        aria-label="Open Izdihar AI Concierge"
        onClick={() => setOpen(true)}
        className={`fixed bottom-24 z-40 flex h-14 w-14 items-center justify-center rounded-full bg-champagne text-charcoal shadow-[0_10px_30px_rgba(198,161,91,0.35)] transition-all hover:scale-105 hover:shadow-[0_12px_34px_rgba(198,161,91,0.5)] lg:bottom-8 ${
          locale === "ar" ? "left-5" : "right-5"
        } ${open ? "scale-0" : "scale-100"}`}
      >
        <Sparkles className="h-6 w-6" strokeWidth={1.6} />
      </button>

      <AnimatePresence>
        {open && (
          <motion.div
            initial={{ opacity: 0, y: 30, scale: 0.96 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: 30, scale: 0.96 }}
            transition={{ duration: 0.35, ease: [0.22, 1, 0.36, 1] }}
            className={`fixed bottom-0 z-50 flex h-[70vh] max-h-[600px] w-full flex-col overflow-hidden border border-border bg-warm-white shadow-2xl sm:bottom-8 sm:h-[560px] sm:w-[380px] sm:rounded-lg ${
              locale === "ar" ? "sm:left-5" : "sm:right-5"
            }`}
          >
            <div className="flex items-center justify-between bg-charcoal px-5 py-4">
              <div>
                <p className="font-display text-lg text-champagne">{dict.concierge.title}</p>
                <p className="text-xs text-white/60">{dict.concierge.subtitle}</p>
              </div>
              <button onClick={() => setOpen(false)} aria-label="Close">
                <X className="h-5 w-5 text-white/60 hover:text-champagne" strokeWidth={1.5} />
              </button>
            </div>

            <div className="flex-1 space-y-3 overflow-y-auto bg-warm-white px-5 py-4">
              {messages.map((m, i) => (
                <div
                  key={i}
                  className={`max-w-[85%] rounded-lg px-4 py-2 text-sm leading-relaxed ${
                    m.role === "user"
                      ? "ms-auto bg-champagne-ivory text-charcoal"
                      : "bg-ivory text-charcoal/85"
                  }`}
                >
                  {m.text}
                </div>
              ))}

              {showFallback && (
                <div className="flex flex-col gap-2 pt-2">
                  <p className="text-xs text-warm-grey">{dict.concierge.leadPrompt}</p>
                  <div className="flex flex-wrap gap-2">
                    <a
                      href={whatsappLink(locale)}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="rounded-full border border-champagne/50 px-3 py-1.5 text-xs text-charcoal hover:bg-champagne-ivory"
                    >
                      {dict.concierge.whatsapp}
                    </a>
                    <a href="#plan" onClick={() => setOpen(false)} className="rounded-full border border-champagne/50 px-3 py-1.5 text-xs text-charcoal hover:bg-champagne-ivory">
                      {dict.concierge.quote}
                    </a>
                  </div>
                </div>
              )}

              {messages.length === 1 && (
                <div className="flex flex-col gap-2 pt-2">
                  {dict.concierge.quickQuestions.slice(0, 6).map((q) => (
                    <button
                      key={q}
                      onClick={() => send(q)}
                      className="rounded-md border border-border bg-white px-3 py-2 text-left text-xs text-charcoal/75 hover:border-champagne hover:text-champagne"
                    >
                      {q}
                    </button>
                  ))}
                </div>
              )}
            </div>

            <div className="flex items-center gap-2 border-t border-border bg-warm-white p-3">
              <input
                value={input}
                onChange={(e) => setInput(e.target.value)}
                onKeyDown={(e) => e.key === "Enter" && send(input)}
                placeholder={dict.concierge.placeholder}
                className="flex-1 rounded-full border border-border bg-white px-4 py-2 text-sm text-charcoal outline-none placeholder:text-warm-grey/70 focus:border-champagne"
              />
              <button
                onClick={() => send(input)}
                aria-label="Send"
                className="flex h-9 w-9 items-center justify-center rounded-full bg-champagne text-charcoal"
              >
                <Send className="h-4 w-4" strokeWidth={1.6} />
              </button>
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </>
  );
}

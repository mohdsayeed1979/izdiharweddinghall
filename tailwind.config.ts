import type { Config } from "tailwindcss";

const config: Config = {
  darkMode: "class",
  content: ["./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        // Light luxury wedding palette — light-first, dark used only as accent sections.
        ivory: "#FAF7F1", // primary warm ivory background
        "champagne-ivory": "#F4EFE7", // soft champagne/beige alternating section bg
        "warm-white": "#FFFDFC", // card surfaces
        charcoal: "#252321", // primary text + the few intentional dark sections
        "warm-grey": "#6F6962", // secondary text
        champagne: "#C6A15B", // champagne gold — primary accent
        "champagne-hover": "#B68E48",
        "gold-light": "#E1C98D",
        "champagne-muted": "#D8CBB8",
        border: "#E8E0D5", // soft border
        taupe: "#9D9182",
      },
      fontFamily: {
        display: ["var(--font-display)", "serif"],
        sans: ["var(--font-sans)", "sans-serif"],
        arabic: ["var(--font-arabic)", "sans-serif"],
      },
      maxWidth: {
        content: "1440px",
      },
      letterSpacing: {
        widest2: "0.25em",
      },
      transitionTimingFunction: {
        luxury: "cubic-bezier(0.22, 1, 0.36, 1)",
      },
    },
  },
  plugins: [],
};

export default config;

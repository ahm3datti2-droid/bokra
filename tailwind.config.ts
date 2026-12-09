import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}",
    "./lib/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        royal: {
          DEFAULT: "#1D4ED8",
          dark: "#1E3A8A",
          light: "#DBEAFE",
        },
        turquoise: {
          DEFAULT: "#06B6D4",
          dark: "#0E7490",
          light: "#CFFAFE",
        },
        sunny: {
          DEFAULT: "#FFC107",
          dark: "#D97706",
          light: "#FEF3C7",
        },
        coral: {
          DEFAULT: "#FF6B4A",
          dark: "#EA580C",
          light: "#FFEDD5",
        },
        cream: "#FFFBF3",
        ink: "#1F2937",
      },
      fontFamily: {
        sans: ["var(--font-cairo)", "Cairo", "Tajawal", "system-ui", "sans-serif"],
      },
    },
  },
  plugins: [],
};

export default config;

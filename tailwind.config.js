/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        'futsal-primary': '#70152e',
        'futsal-secondary': '#570e21',
        'futsal-bg': '#2b0000',
        'futsal-accent': '#3f0814',
        'futsal-card': '#1a0000',
        'futsal-border': '#4a0a18',
        'futsal-text': '#f5e6e8',
        'futsal-muted': '#a08085',
        'futsal-gold': '#d4a574',
      }
    },
  },
  plugins: [],
}

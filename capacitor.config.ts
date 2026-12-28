import type { CapacitorConfig } from '@capacitor/cli'

const config: CapacitorConfig = {
  appId: 'app.motolog.mobile',
  appName: 'MotoLog',
  webDir: 'capacitor-web',
  // Tahap B: shell native memuat aplikasi Next.js yang sudah di-deploy agar
  // server action, API, dan cookie PIN tetap berjalan tanpa static export.
  server: {
    url: process.env.CAPACITOR_SERVER_URL ?? 'https://motolog-sandy.vercel.app',
  },
  android: {
    // Wajib untuk plugin background-geolocation agar GPS tidak berhenti
    // setelah 5 menit di latar belakang.
    useLegacyBridge: true,
  },
}

export default config

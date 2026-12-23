# PulseOS — Gym Revenue CRM, Renewal Engine & Member Join Portal

Executive fitness club CRM with real-time MRR revenue telemetry, 6-month growth charts, 1-click +30d membership renewals, WhatsApp retention nudges, and public join portal.

- **Live Production Demo:** https://www.thea21.in/demos/pulseos
- **Product Landing View:** https://www.thea21.in/demos/pulseos?view=landing
- **Built by:** [TheA21 Technologies](https://www.thea21.in)

---

## Key Capabilities

- 3-in-1 Experience: Fitness Studio Landing + Executive Owner Admin CRM + Public Join Portal
- Real-time Supabase PostgreSQL persistence with MRR KPI cards, expiring-soon filters & 6-month revenue trend chart
- 1-click `+30d Renew` action & pre-filled `WhatsApp Remind` retention workflows

## Tech Stack

- **Framework:** Next.js 16 (App Router, React 19, TypeScript)
- **Styling & Motion:** Tailwind CSS + Framer Motion + Lucide Icons
- **Database & RLS:** Supabase PostgreSQL (`supabase/schema.sql`)

## Quick Start

1. Clone this repository and install dependencies:
   ```bash
   npm install
   ```
2. Create `.env.local` from `.env.local.example` with your Supabase URL & Publishable Key.
3. Run `supabase/schema.sql` in your Supabase SQL Editor.
4. Start locally or create a production build:
   ```bash
   npm run dev
   npm run build
   ```

# Ahmadpur Graphic 3 — Photography & Videography Studio Website

Complete editorial studio website and booking experience for **Ahmadpur Graphic 3** (Ahmadpur East, Punjab, Pakistan | WhatsApp: +92 302 9155776).

## Included Files
- `index.html` — Complete self-contained 5-page website (Overview, Portfolio, Packages, About, Booking / Check Availability) plus a frontend Admin Dashboard prototype.
- `assets/` — Illustrative editorial sample photographs (replace with Ahmadpur Graphic 3's original client work).
- `backend-schema.sql` — Production-ready PostgreSQL / Supabase schema with duplicate-booking protection, blocked time slots, packages, portfolio, and studio settings.

## Important Customization Notes
1. **Original Logo**: Replace the typographic `.brand-mark` AG3 monogram with your original transparent PNG logo variants (light and dark).
2. **Real Portfolio Photos**: Replace the illustrative sample images inside `STUDIO_CONFIG.portfolio` with your studio's actual photography and update captions.
3. **Package Pricing & Deliverables**: Edit `STUDIO_CONFIG.packages` (or test edits inside the Admin prototype) with your confirmed PKR pricing, coverage hours, and deliverables.
4. **Backend Integration**: The included HTML runs as a self-contained browser preview using `localStorage` for demonstration only. For real multi-device sync, secure admin authentication, database storage, and automated notifications, deploy an API connected to `backend-schema.sql`.

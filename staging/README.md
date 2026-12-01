# EduDesk staging (free-tier)

This is an isolated GitHub staging branch. Production `main`, the live Cloudflare Worker, and the existing Supabase `public.app_state` are unchanged.

Staging deploy is **not yet live**. A separate Supabase project and Cloudflare Worker deployment are required. The existing account has two Supabase projects, including production EduDesk; do not reuse either as a staging database without confirming its purpose and making backups.

Features excluded by request: online QR verification and automatic WhatsApp QR sending. WhatsApp manual click-to-chat remains.

Security gate: do not deploy real student data until role authorization, migrations, conflict-safe writes, token refresh, RLS, and browser/mobile tests are verified. AI must validate Supabase JWT and must not receive student records by default.

# Harshada Enterprises billing

A single-page billing app for Harshada Enterprises: create invoices in the same layout as the business's printed invoice, download them as one-page A4 PDFs, and keep customers, items and invoice history.

**Open it:** https://thekulkarnifactor.github.io/harshada-billing/ (once GitHub Pages is on)

## Where your data is kept
- **With Supabase (recommended):** sign in on the site and invoices are saved in your Supabase database, so they are the same on every phone and computer. Setup below.
- **Without Supabase:** invoices are saved in the browser on that device only. Use **Settings → Download backup** to keep a copy.
- **As the Claude artifact on claude.ai:** invoices are saved to your Claude account.

## Supabase setup (one time)
1. Create a free project at https://supabase.com (region: Mumbai).
2. **SQL Editor → New query**, paste `supabase/schema.sql`, click **Run**.
3. **Authentication → Users → Add user → Create new user**: your email and a password, tick **Auto Confirm User**.
4. **Authentication → Sign In / Providers**: turn **off** "Allow new users to sign up", so nobody else can make an account.
5. **Project Settings → API Keys**: copy the **Project URL** and the **publishable** (or `anon`) key into `config.js`. Never use the `service_role` / secret key.

The publishable key is meant to be public; the row-level security in `schema.sql` is what keeps the data private to your login.

## Files
- `config.js` – Supabase URL and publishable key.
- `supabase/schema.sql` – database table and security rules.
- `index.html` – the whole app (no build step). PDF export uses html2canvas and jsPDF from cdnjs.

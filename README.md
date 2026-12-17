# Crystal People

React + Vite performance check-in prototype for Crystal Group.

## Run locally
```bash
npm install
Copy-Item .env.example .env
npm run dev
```
The app runs in local demo mode without Supabase credentials. Add Supabase URL and publishable/anon key to `.env` to persist reviews.

## Demo accounts
- Manager: `manager@crystal.com` / `crystal123`
- Employee: `ava.patel@crystal.com` / `crystal123`

## Supabase
Run `supabase/schema.sql` in the Supabase SQL Editor, then configure `.env`. The schema seeds 20 employees and creates monthly reviews with a unique employee/month constraint. The assignment permits hardcoded demo login; this is not production authentication. Replace it with Supabase Auth and role-aware RLS before real use.

## AI feedback
Deploy `supabase/functions/generate-feedback/index.ts`, then set `GEMINI_API_KEY` as a Supabase secret. The API key stays server-side. AI suggestions are editable and manual review submission works without AI.

```bash
supabase secrets set GEMINI_API_KEY=your_key
supabase functions deploy generate-feedback
```

## Build and deploy
```bash
npm run build
```
Deploy `dist` to Vercel and configure the same Vite environment variables. Verify both demo roles, database persistence, duplicate review handling and AI fallback before submission.

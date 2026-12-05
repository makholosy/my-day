# My Journal

*Designed and built by Mohamed A. Mahmoud. © 2026. All rights reserved.*

A calm daily tracker: areas, tasks with branches, a daily check-in (happiness, energy, anxiety…), calendar, stats, tidy-up, backup. Works offline, installs on a phone's home screen, and syncs between devices through a free Supabase database.

## 1. Put it on GitHub Pages
1. Repo → **Settings → Pages → Build and deployment → Deploy from a branch → `main` / root → Save**.
2. After a minute it's live at `https://<your-username>.github.io/<repo-name>/`.

## 2. Turn on cloud sync (Supabase, free)
1. Create a free project at supabase.com.
2. **SQL Editor → New query**, paste everything from `supabase.sql`, **Run**.
3. **Authentication → Sign In / Providers → Email**: switch **Confirm email** off (simplest for a personal app).
4. **Project Settings → API**: copy the **Project URL** and the **anon / publishable** key.
5. Put them in `config.js` (`supabaseUrl`, `supabaseKey`) and commit. The anon key is meant to be public; the database rules in `supabase.sql` make each person see only their own rows.

## 3. Use it
- **iPhone:** open the Pages address in Safari → Share → **Add to Home Screen**.
- **Computer:** open it in Chrome/Edge → install icon in the address bar.
- Tap **☁️ Sync**, create an account (email + password), and sign in with the same details on every device.

## Streaks, encouragement, verse of the day, reminders
- Big streak on top (gentle by default: one missed day doesn't reset it; switch to strict in ☰ More → Reminders & inspiration). Every task also has its own streak: tap its 🔥/× chip.
- A kind message appears when you finish something; milestones get a special one.
- A verse or hadith (with tashkeel) shows each day; add your own in the same panel.
- Reminders: notifications work while the app is open/recently active; for a reminder that always rings, use "Add a daily reminder to my calendar".

## Notes
- Local first: everything is saved on the device immediately and pushed to the cloud when online.
- If two devices edit the same day while offline, the most recent save of that day wins.
- Sign in on your second device **before** customizing areas there; the cloud copy of your areas is applied on first sign-in.
- 💾 **Backup** downloads a copy of everything, and restores it later (also how you bring data over from the Claude version).

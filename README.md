# WealthRings

See your household's wealth, year by year. WealthRings tracks what you own and what you owe across several accounts, for people who don't want to link their bank.

Live app: https://wealthrings.vercel.app/

## What it does

- **Core:** enter a starting and ending balance for each account and year, then see total net worth, the yearly change, and a balance sheet of assets (liquid, retirement, other) and liabilities (credit cards, loans).
- **Guided setup:** tick the accounts you have, choose how many past years to add, and fill in the balances on one list. "Update all balances" opens the same list later. Accounts can carry a bank name, so two checking accounts stay apart.
- **Import a file:** new users can also load balances from an Excel (.xlsx) or CSV file, with one row per account and one column per year. The setup screen has a template, and shows what was read before anything is saved.
- **Say it or type it:** say "I have $8,200 in checking at Chase, and my 401(k) went from $98,000 to $118,000" and AI fills in the rows. You check them before saving. Speaking needs a browser with speech recognition. On iPhone and iPad, it uses the keyboard's own microphone. Typing always works.
- **Income vs expenses:** upload a CSV of transactions and see monthly totals.
- **Optional login:** try the demo with no login, or create an account to save entries and open them on another device.

## Run it

- **Without AI:** open `index.html` in a browser. Everything works except the AI box.
- **With AI:** import this repository into [Vercel](https://vercel.com/new), add an environment variable named `GEMINI_API_KEY` with a key from [Google AI Studio](https://aistudio.google.com/api-keys), and redeploy. Never put the key in this repository.

## Turn on login (optional)

The app runs without login until `config.js` is filled in.

1. Create a [Supabase](https://supabase.com/dashboard) project. In its SQL Editor, run `supabase/setup.sql` once, then `supabase/delete-account.sql` once. They create the table, the rules that keep each person's data private, and the "Delete my account" action.
2. Put the project URL and the **publishable** key in `config.js`. Both are safe to be public. Never add a secret key.
3. In Supabase under Authentication, set the Site URL to the live address. Turn off "Confirm email" unless you have set up your own email sender, because the built-in one only reaches your own team.
4. For Google, add a Google client ID and secret in Supabase, then set `googleSignIn: true` in `config.js`.

Password reset is not built yet.

## Demo data

The app opens with made-up sample accounts. `sample-transactions.csv` is a made-up file for trying the CSV upload. CSV files need the columns `date` (MM/DD/YYYY), `description` and `amount` (positive for income, negative for expenses).

## Limits

- Use sample data only. Demo entries are saved in your browser, and signed-in entries are stored in Supabase. Words typed or spoken in the AI box, plus account and bank names, are sent to Google Gemini. Speech is turned into text by the browser, which may use its maker's service.
- If an account has no balance for a year, the app uses its last known balance and says so.
- The yearly change includes money added to accounts, so it is a change in balances and not investment performance.
- Enter real estate as its value minus the mortgage, and don't add that mortgage again as a loan.
- US dollars only. This is a learning project, not financial advice.

## Files

- `index.html`: the app
- `config.js`: public login settings
- `supabase/setup.sql`: database table and privacy rules
- `supabase/delete-account.sql`: lets a signed-in person delete their own account
- `privacy.html`: privacy page
- `vendor/supabase.js`: Supabase browser library 2.121.0 (MIT)
- `vendor/read-excel-file.js`: Excel reader, read-excel-file 9.3.32 (MIT)
- `api/parse.js`: the server function that calls Gemini, so the key stays private
- `sample-transactions.csv`: demo transactions

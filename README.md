# WealthRings

See your household's wealth, year by year. WealthRings tracks what you own and what you owe across several accounts, for people who don't want to link their bank.

Live app: https://wealthrings.vercel.app/

## What it does

- **Core:** enter a starting and ending balance for each account and year, then see total net worth, the yearly change, and a balance sheet of assets (liquid, retirement, other) and liabilities (credit cards, loans).
- **AI entry:** type "My 401(k) went from $98,000 to $118,000 this year" and AI fills in the account, year and balances. You check them before saving.
- **Income vs expenses:** upload a CSV of transactions and see monthly totals.

## Run it

- **Without AI:** open `index.html` in a browser. Everything works except the AI box.
- **With AI:** import this repository into [Vercel](https://vercel.com/new), add an environment variable named `GEMINI_API_KEY` with a key from [Google AI Studio](https://aistudio.google.com/api-keys), and redeploy. Never put the key in this repository.

## Demo data

The app opens with made-up sample accounts. `sample-transactions.csv` is a made-up file for trying the CSV upload. CSV files need the columns `date` (MM/DD/YYYY), `description` and `amount` (positive for income, negative for expenses).

## Limits

- Use sample data only. Entries are saved in your browser. Sentences typed in the AI box, plus account names, are sent to Google Gemini.
- The yearly change includes money added to accounts, so it is a change in balances and not investment performance.
- Enter real estate as its value minus the mortgage, and don't add that mortgage again as a loan.
- US dollars only. This is a learning project, not financial advice.

## Files

- `index.html`: the app
- `api/parse.js`: the server function that calls Gemini, so the key stays private
- `sample-transactions.csv`: demo transactions

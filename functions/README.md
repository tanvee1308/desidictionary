# Desi Dictionary — Cloud Functions

## generatePhrases (callable)

Proxies phrase generation to Gemini so the **API key never leaves the server**.

- **First deploy:** Firebase will prompt for `GEMINI_API_KEY` and store it in `.env.desidictionary-jxj2tw` (do not commit this file).
- **To update the key:** Edit the value in `.env.desidictionary-jxj2tw` and redeploy, or delete the file and run `firebase deploy --only functions` to be prompted again.

### Deploy

```bash
cd functions
npm install
cd ..
firebase deploy --only functions
```

Add `functions/.env.*` to `.gitignore` so the key is never committed.

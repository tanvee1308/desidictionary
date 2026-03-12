# Fix "API key not valid" for generatePhrases

1. **Get a Gemini API key**
   - Open https://aistudio.google.com/app/apikey
   - Sign in, click **Create API key** (use your Firebase project or create one)
   - Copy the key (starts with `AIza...`)

2. **Set it for the Cloud Function**
   - Open https://console.cloud.google.com
   - Select project **desidictionary-jxj2tw**
   - Go to **Cloud Run** (or **Functions** if 1st gen) → open **generatePhrases**
   - Click **Edit & deploy new revision** (or **Edit**)
   - Under **Variables & secrets** (or **Environment variables**), add:
     - Name: `GEMINI_API_KEY`
     - Value: paste your key (no quotes, no spaces)
   - Deploy the new revision

   **Or** from the project root:
   ```bash
   cd functions && firebase deploy --only functions
   ```
   When prompted for `GEMINI_API_KEY`, paste the key.

3. **If it still says invalid**
   - Create a **new** key at aistudio.google.com (old one may be revoked)
   - Ensure **Generative Language API** is enabled: https://console.cloud.google.com/apis/library/generativelanguage.googleapis.com

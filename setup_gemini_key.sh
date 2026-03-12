#!/bin/bash
# Setup Gemini API key in .env file, Firestore, and deploy Cloud Functions
# Run: bash setup_gemini_key.sh

set -e
cd "$(dirname "$0")"

echo ""
echo "=== Desi Dictionary — Gemini API Key Setup ==="
echo ""
echo "Get your key from: https://aistudio.google.com/app/apikey"
echo ""
read -sp "Paste your Gemini API key (input hidden): " API_KEY
echo ""

if [ -z "$API_KEY" ]; then
  echo "Error: No key provided. Exiting."
  exit 1
fi

# 1. Write to .env file
echo "GEMINI_API_KEY=$API_KEY" > functions/.env.desidictionary-jxj2tw
echo "[1/3] Saved to functions/.env.desidictionary-jxj2tw"

# 2. Write to Firestore config/app document
echo "[2/3] Writing to Firestore config/app..."
cd functions
node -e "
const { initializeApp, applicationDefault } = require('firebase-admin/app');
const { getFirestore } = require('firebase-admin/firestore');

// Use firebase CLI credentials
process.env.GOOGLE_APPLICATION_CREDENTIALS = '';
const app = initializeApp({ projectId: 'desidictionary-jxj2tw' });
const db = getFirestore();

(async () => {
  try {
    await db.doc('config/app').set({ geminiApiKey: process.argv[1] }, { merge: true });
    console.log('  Written to Firestore config/app.geminiApiKey');
  } catch (e) {
    console.log('  Could not write to Firestore (will use .env instead): ' + e.message);
    console.log('  You can manually set it in Firebase Console > Firestore > config > app > geminiApiKey');
  }
  process.exit(0);
})();
" "$API_KEY" 2>&1 || echo "  Firestore write skipped (will use .env file instead)"
cd ..

# 3. Deploy Cloud Functions
echo "[3/3] Deploying Cloud Functions..."
firebase deploy --only functions --project=desidictionary-jxj2tw

echo ""
echo "=== Done! ==="
echo "Your admin panel should now be able to generate phrases."
echo "Test it by clicking 'Generate' on any lesson in the admin panel."
echo ""

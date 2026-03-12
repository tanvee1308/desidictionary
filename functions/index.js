// Desi Dictionary Cloud Functions — v2
import { onCall, HttpsError } from "firebase-functions/v2/https";
import { defineString } from "firebase-functions/params";
import { getStorage } from "firebase-admin/storage";
import { getFirestore } from "firebase-admin/firestore";
import { TextToSpeechClient } from "@google-cloud/text-to-speech";
import { getApps, initializeApp } from "firebase-admin/app";

if (!getApps().length) initializeApp();

const geminiApiKey = defineString("GEMINI_API_KEY", { description: "Gemini API key for phrase generation" });

const TTS_LANG = { hi: "hi-IN", gu: "gu-IN", mr: "mr-IN", pa: "pa-IN", ur: "ur-PK" };

/**
 * Get Gemini API key: Firestore config/app or config doc with type "app", then env GEMINI_API_KEY.
 */
async function getGeminiKey() {
  const readKey = (data) => {
    const v = data?.geminiApiKey ?? data?.GEMINI_API_KEY;
    return (typeof v === "string" && v.trim()) ? v.trim() : null;
  };
  try {
    const db = getFirestore();
    // 1) Explicit document config/app
    const appSnap = await db.doc("config/app").get();
    const fromApp = appSnap.exists ? readKey(appSnap.data()) : null;
    if (fromApp) return fromApp;
    // 2) config collection, document with type === "app"
    const configSnap = await db.collection("config").where("type", "==", "app").limit(1).get();
    if (!configSnap.empty) {
      const fromType = readKey(configSnap.docs[0].data());
      if (fromType) return fromType;
    }
  } catch (e) {
    console.warn("config read failed:", e.message);
  }
  return geminiApiKey.value() || null;
}

/**
 * Callable: generatePhrases. API key: Firestore config/app or config doc with type "app" (field geminiApiKey), or env GEMINI_API_KEY.
 */
export const generatePhrases = onCall(
  { region: "us-central1" },
  async (request) => {
    const key = await getGeminiKey();
    if (!key) {
      throw new HttpsError(
        "failed-precondition",
        "Gemini API key not set. EASIEST: Firestore → collection 'config', document 'app' (or any doc with type 'app'), field 'geminiApiKey' = your key from https://aistudio.google.com/app/apikey (no redeploy)."
      );
    }

    const { prompt } = request.data || {};
    if (!prompt || typeof prompt !== "string") {
      throw new HttpsError("invalid-argument", "Missing or invalid 'prompt'");
    }

    const url = `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${encodeURIComponent(key)}`;
    const body = {
      contents: [{ parts: [{ text: prompt }] }],
      generationConfig: {
        maxOutputTokens: 8192,
        temperature: 0.6,
        responseMimeType: "application/json",
      },
      safetySettings: [
        { category: "HARM_CATEGORY_HARASSMENT", threshold: "BLOCK_ONLY_HIGH" },
        { category: "HARM_CATEGORY_HATE_SPEECH", threshold: "BLOCK_ONLY_HIGH" },
        { category: "HARM_CATEGORY_SEXUALLY_EXPLICIT", threshold: "BLOCK_ONLY_HIGH" },
        { category: "HARM_CATEGORY_DANGEROUS_CONTENT", threshold: "BLOCK_ONLY_HIGH" },
      ],
    };
    const doRequest = () => fetch(url, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body),
    });

    let res = await doRequest();
    let data = await res.json();
    // Retry once on success but invalid/empty response (e.g. truncated JSON)
    if (!data.error && !data.candidates?.[0]?.content?.parts?.[0]?.text) {
      await new Promise((r) => setTimeout(r, 500));
      res = await doRequest();
      data = await res.json();
    }
    if (data.error) {
      const e = data.error;
      const msg = e.message || e.status || "Gemini API error";
      let full = `Gemini: ${msg}${e.code ? ` (code ${e.code})` : ""}`;
      const isInvalidKey = (e.message || "").toLowerCase().includes("api key not valid") ||
        (e.details && Array.isArray(e.details) && e.details.some(d => d.reason === "API_KEY_INVALID"));
      if (isInvalidKey) {
        full += ". Fix: 1) Get a key at https://aistudio.google.com/app/apikey 2) Google Cloud Console → Cloud Run (or Functions) → generatePhrases → Edit → set env var GEMINI_API_KEY 3) Redeploy.";
      } else if (e.details) {
        full += ` | ${JSON.stringify(e.details)}`;
      }
      console.error("generatePhrases Gemini error:", JSON.stringify(e));
      throw new HttpsError("unknown", full);
    }

    const text = data.candidates?.[0]?.content?.parts?.[0]?.text ?? "";
    const finishReason = data.candidates?.[0]?.finishReason;
    if (!text && finishReason) {
      const msg = `Gemini returned no text. finishReason: ${finishReason} (SAFETY or RECITATION may block script output)`;
      console.error("generatePhrases no text:", finishReason, data.candidates?.[0]);
      throw new HttpsError("unknown", msg);
    }
    return { text };
  }
);

/**
 * Callable: generatePhraseAudio
 * Body: { path: string, phraseId: string, text: string, langCode: string }
 *   path = Firestore path to collection, e.g. "content/hi/stages/1/lessons/1/phrases"
 *   text = native script to speak
 * Returns: { audioUrl: string }
 * Generates TTS, uploads to Storage, updates phrase doc with audioUrl.
 */
export const generatePhraseAudio = onCall(
  { region: "us-central1" },
  async (request) => {
    const { path, phraseId, text, langCode } = request.data || {};
    if (!path || !phraseId || text == null || !langCode) {
      throw new HttpsError("invalid-argument", "Missing path, phraseId, text, or langCode");
    }
    const lang = TTS_LANG[langCode] || "hi-IN";
    const tts = new TextToSpeechClient();
    const [response] = await tts.synthesizeSpeech({
      input: { text: String(text) },
      voice: { languageCode: lang },
      audioConfig: { audioEncoding: "MP3" },
    });
    const buffer = response.audioContent;
    if (!buffer || !(buffer instanceof Uint8Array)) {
      throw new HttpsError("internal", "TTS produced no audio");
    }
    const storagePath = `content_audio/${path}/${phraseId}.mp3`;
    const bucket = getStorage().bucket();
    const file = bucket.file(storagePath);
    await file.save(Buffer.from(buffer), { contentType: "audio/mpeg" });
    const [url] = await file.getSignedUrl({
      action: "read",
      expires: "03-01-2500",
    });
    const audioUrl = url;
    const db = getFirestore();
    await db.doc(`${path}/${phraseId}`).set({ audioUrl }, { merge: true });
    return { audioUrl };
  }
);

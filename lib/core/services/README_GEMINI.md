# Gemini Integration

## Getting your API key
1. Go to https://aistudio.google.com/app/apikey
2. Create a new API key (free tier available)
3. Paste it into `gemini_service.dart`:

```dart
static const String apiKey = 'YOUR_GEMINI_API_KEY';
```

## What Gemini powers

| Feature | Gemini call |
|---|---|
| Morni chat | Multi-turn conversation with full history |
| Vocabulary card — cultural note | Per-word cultural insight |
| Vocabulary card — pronunciation tip | English-comparable pronunciation guide |
| Handwriting — character tip | Stroke order + memory trick |
| Home screen — daily motivation | Personalised to name, language, streak |

## Model
`gemini-2.0-flash` — Fastest Gemini 2.0 model, ideal for low-latency app interactions.

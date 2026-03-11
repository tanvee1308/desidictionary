# The Desi Dictionary — Flutter App

A South Asian heritage language learning app for the diaspora.

## Setup in Cursor

### Prerequisites
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / Xcode (for device simulators)

### Getting Started

```bash
# Install dependencies
flutter pub get

# Run on iOS simulator
flutter run -d iPhone

# Run on Android emulator
flutter run -d emulator

# Run on Chrome (web)
flutter run -d chrome
```

### Project Structure

```
lib/
├── main.dart                      # Entry point
├── app.dart                       # Router + shell
├── core/
│   ├── theme/app_theme.dart       # Brand colours & typography
│   ├── constants/app_constants.dart
│   └── providers/
│       ├── app_provider.dart
│       ├── user_provider.dart
│       ├── vocabulary_provider.dart
│       ├── badges_provider.dart
│       ├── leaderboard_provider.dart
│       └── festivals_provider.dart
├── data/
│   ├── models/                    # WordModel, UserModel, BadgeModel, FestivalModel
│   └── languages/                 # Hindi + all 5 language vocab data
└── features/
    ├── onboarding/                 # Welcome flow
    ├── language_select/            # Language picker
    ├── home/                       # Dashboard
    ├── vocabulary/                 # Stage-based flashcard learning
    ├── morni/                      # AI speaking partner
    ├── handwriting/                # Script tracing
    ├── badges/                     # Achievement system
    ├── festivals/                  # Festival phrases & culture
    └── leaderboard/                # Rankings + challenges
```

## Features

| Feature | Status |
|---|---|
| Onboarding (4 screens) | ✅ |
| Language selection (5 languages) | ✅ |
| Home dashboard | ✅ |
| Vocabulary stages (flashcards) | ✅ |
| Hindi, Gujarati, Marathi, Punjabi, Urdu data | ✅ |
| Morni AI chat | ✅ (mock — plug in Anthropic API key) |
| Handwriting practice | ✅ |
| Badges system (11 badges) | ✅ |
| Festivals (Diwali, Eid, Holi, Vaisakhi, Navratri) | ✅ |
| Leaderboard + challenges | ✅ |
| XP + streak system | ✅ |

## Connecting Morni to the Real Anthropic API

In `lib/features/morni/morni_screen.dart`, replace the `_getMorniResponse()` method with a real API call:

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String> _getMorniResponseFromAPI(String input) async {
  final response = await http.post(
    Uri.parse('https://api.anthropic.com/v1/messages'),
    headers: {
      'x-api-key': 'YOUR_API_KEY',
      'anthropic-version': '2023-06-01',
      'content-type': 'application/json',
    },
    body: jsonEncode({
      'model': 'claude-opus-4-5',
      'max_tokens': 1024,
      'system': AppConstants.morniSystemPrompt,
      'messages': [
        {'role': 'user', 'content': input}
      ],
    }),
  );
  
  final data = jsonDecode(response.body);
  return data['content'][0]['text'];
}
```

## Brand

- Primary: Terracotta red `#E8665A`
- Secondary: Saffron `#F4A261`
- Accent: Mehndi green `#2D6A4F`
- Gold: Turmeric `#E9C46A`
- Background: Warm cream `#FFF8F2`
- Font: Plus Jakarta Sans (via Google Fonts)

## Languages Included

| Language | Script | Stages |
|---|---|---|
| Hindi | देवनागरी (Devanagari) | Greetings, Family, Food, Numbers, Colours |
| Gujarati | ગુજરાતી | Greetings, Family, Food |
| Marathi | मराठी (Devanagari) | Greetings, Family, Food |
| Punjabi | ਗੁਰਮੁਖੀ (Gurmukhi) | Greetings, Family, Food |
| Urdu | اردو (Nastaliq) | Greetings, Family, Food |

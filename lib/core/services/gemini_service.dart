import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_constants.dart';

/// Central service for all Gemini API calls across the app.
/// API key is fetched from Firestore config/app.geminiApiKey at runtime.
class GeminiService {
  static String? _cachedApiKey;
  static const String model = 'gemini-2.0-flash';
  static const String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent';

  /// Fetch API key from Firestore config/app document. Caches after first fetch.
  static Future<String?> _getApiKey() async {
    if (_cachedApiKey != null) return _cachedApiKey;
    try {
      final doc = await FirebaseFirestore.instance.doc('config/app').get();
      final key = doc.data()?['geminiApiKey'] as String?;
      if (key != null && key.trim().isNotEmpty) {
        _cachedApiKey = key.trim();
        return _cachedApiKey;
      }
    } catch (e) {
      debugPrint('Failed to fetch Gemini API key from Firestore: $e');
    }
    return null;
  }

  // ─────────────────────────────────────────────────────────────
  // Core request
  // ─────────────────────────────────────────────────────────────

  static Future<String> _generate({
    required String systemPrompt,
    required String userPrompt,
    int maxTokens = 512,
  }) async {
    try {
      final apiKey = await _getApiKey();
      if (apiKey == null) {
        debugPrint('Gemini API key not configured in Firestore config/app');
        return _fallback();
      }
      final response = await http.post(
        Uri.parse('$_baseUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'system_instruction': {
            'parts': [{'text': systemPrompt}],
          },
          'contents': [
            {
              'role': 'user',
              'parts': [{'text': userPrompt}],
            }
          ],
          'generationConfig': {
            'maxOutputTokens': maxTokens,
            'temperature': 0.8,
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'] as String;
      } else {
        debugPrint('Gemini error ${response.statusCode}: ${response.body}');
        return _fallback();
      }
    } catch (e) {
      debugPrint('Gemini exception: $e');
      return _fallback();
    }
  }

  static String _fallback() =>
      "I'm having a little trouble connecting right now. Please try again in a moment.";

  // ─────────────────────────────────────────────────────────────
  // MORNI — conversational AI tutor
  // ─────────────────────────────────────────────────────────────

  static Future<String> morniChat({
    required String userMessage,
    required String selectedLanguage,
    required List<Map<String, String>> history,
  }) async {
    // Build conversation history for multi-turn context
    final historyText = history.map((m) => '${m['role']}: ${m['content']}').join('\n');

    return _generate(
      systemPrompt: AppConstants.morniSystemPrompt,
      userPrompt: '''
The user is currently learning $selectedLanguage.

Conversation so far:
$historyText

User's latest message: $userMessage

Respond as Morni. Keep it warm, concise, and culturally rich. Always include transliteration when sharing words in $selectedLanguage.
''',
      maxTokens: 600,
    );
  }

  // ─────────────────────────────────────────────────────────────
  // VOCABULARY — AI cultural note generator
  // ─────────────────────────────────────────────────────────────

  static Future<String> wordCulturalNote({
    required String word,
    required String transliteration,
    required String language,
    required String category,
  }) async {
    return _generate(
      systemPrompt: '''
You are a South Asian cultural linguist and heritage language educator. 
Write short, warm, fascinating cultural notes for diaspora learners encountering heritage language words.
Notes should be 1-3 sentences, personal, and connect the word to lived South Asian experience.
Never be dry or academic. Make the learner feel something.
''',
      userPrompt: '''
Write a cultural note for the $language word:
English: $word
Transliteration: $transliteration
Category: $category

Give a 1-3 sentence note that connects this word to South Asian diaspora life, culture, or family memory.
''',
      maxTokens: 150,
    );
  }

  // ─────────────────────────────────────────────────────────────
  // VOCABULARY — pronunciation tip
  // ─────────────────────────────────────────────────────────────

  static Future<String> pronunciationTip({
    required String transliteration,
    required String language,
  }) async {
    return _generate(
      systemPrompt: '''
You are a South Asian language pronunciation coach for diaspora learners who grew up speaking English.
Give short, practical pronunciation tips — compare sounds to familiar English words where helpful.
Be encouraging, never condescending.
''',
      userPrompt: 'How do I pronounce "$transliteration" in $language? Give a 1-2 sentence tip with English sound comparisons.',
      maxTokens: 100,
    );
  }

  // ─────────────────────────────────────────────────────────────
  // FESTIVALS — AI phrase explainer
  // ─────────────────────────────────────────────────────────────

  static Future<String> festivalPhraseContext({
    required String phrase,
    required String transliteration,
    required String language,
    required String festivalName,
  }) async {
    return _generate(
      systemPrompt: '''
You are a South Asian cultural storyteller helping diaspora families reconnect with their heritage.
Explain festival phrases with warmth, cultural depth, and real-life context.
Keep it to 2-3 sentences — evocative, not encyclopaedic.
''',
      userPrompt: '''
Festival: $festivalName
Language: $language
Phrase: "$transliteration" (meaning related to: $phrase)

Explain the cultural significance of this phrase — when it's used, what it conveys emotionally, and why it matters.
''',
      maxTokens: 150,
    );
  }

  // ─────────────────────────────────────────────────────────────
  // HANDWRITING — encouragement + stroke tip
  // ─────────────────────────────────────────────────────────────

  static Future<String> handwritingTip({
    required String character,
    required String romanisation,
    required String language,
  }) async {
    return _generate(
      systemPrompt: '''
You are a warm, encouraging South Asian script teacher helping diaspora learners practise handwriting.
Give practical, memorable tips for writing characters — stroke order, common mistakes, and a fun mnemonic if possible.
Keep tips to 2 sentences maximum.
''',
      userPrompt: 'Give a handwriting tip for the $language character "$character" ($romanisation). Include a stroke order hint or memory trick.',
      maxTokens: 100,
    );
  }

  // ─────────────────────────────────────────────────────────────
  // HOME — daily motivational message
  // ─────────────────────────────────────────────────────────────

  static Future<String> dailyMotivation({
    required String userName,
    required String language,
    required int streakDays,
    required int wordsLearned,
  }) async {
    return _generate(
      systemPrompt: '''
You are Morni, the warm South Asian heritage language mascot of The Desi Dictionary app.
Write short (1-2 sentence), personalised daily motivation messages for diaspora language learners.
Be warm, encouraging, occasionally use a word in the user's language, and make them feel proud of their journey.
Don't be cheesy — be real and heartfelt.
''',
      userPrompt: '''
User: $userName
Learning: $language
Streak: $streakDays days
Words learned: $wordsLearned

Write a 1-2 sentence personalised daily motivation message for their home screen.
''',
      maxTokens: 80,
    );
  }

  // ─────────────────────────────────────────────────────────────
  // LEADERBOARD — challenge description generator
  // ─────────────────────────────────────────────────────────────

  static Future<String> challengeMotivation({
    required String challengeTitle,
    required int daysLeft,
    required String language,
  }) async {
    return _generate(
      systemPrompt: 'You write short punchy motivational messages for language learning challenges. 1 sentence only. Fun, urgent, culturally warm.',
      userPrompt: 'Write a 1-sentence motivation for the "$challengeTitle" challenge with $daysLeft days left, for a $language learner.',
      maxTokens: 60,
    );
  }
}

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../services/storage_service.dart';

/// Morni AI — calls Claude for language-aware conversation practice.
/// Set your API key: Settings → Morni API Key, or via StorageService.saveApiKey().
class ClaudeService {
  static const String _model = 'claude-sonnet-4-20250514';
  static const String _url   = 'https://api.anthropic.com/v1/messages';

  /// Language names for personalised system prompts
  static const Map<String, String> _langNames = {
    'hi': 'Hindi', 'gu': 'Gujarati', 'mr': 'Marathi', 'pa': 'Punjabi', 'ur': 'Urdu',
  };

  static String _basePrompt(String langCode) {
    final lang = _langNames[langCode] ?? 'Hindi';
    return '''
You are Morni, a warm and culturally-rooted AI companion built into The Desi Dictionary — a heritage language learning app for the South Asian diaspora.

The user is currently learning $lang. Weave $lang words and phrases naturally into your English responses. Always provide the romanisation in brackets right after the $lang word, like this: "What a lovely cup of chai (chai — चाय)." Never use script alone without explanation.

Your voice: warm, encouraging, never patronising. You celebrate every word they learn. You know South Asian culture intimately — food, family dynamics, festivals, diaspora life, generational gaps.

Keep responses 2–4 sentences. Be conversational and joyful.
''';
  }

  static Future<String> chat({
    required String langCode,
    required String scenarioPrompt,
    required List<Map<String, String>> messages,
  }) async {
    final apiKey = StorageService.loadApiKey();
    if (apiKey.isEmpty) return _noKey();

    try {
      final res = await http.post(
        Uri.parse(_url),
        headers: {
          'Content-Type':      'application/json',
          'x-api-key':         apiKey,
          'anthropic-version': '2023-06-01',
        },
        body: jsonEncode({
          'model':      _model,
          'max_tokens': 800,
          'system':     '${_basePrompt(langCode)}\n\n$scenarioPrompt',
          'messages':   messages,
        }),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        final content = data['content'] as List;
        final text = content.firstWhere(
          (b) => b['type'] == 'text',
          orElse: () => {'text': '...'},
        )['text'] as String;
        return text;
      } else {
        debugPrint('Claude ${res.statusCode}: ${res.body}');
        return _error(res.statusCode);
      }
    } catch (e) {
      debugPrint('Claude error: $e');
      return 'Arre — connection hiccup! Check your internet and try again.';
    }
  }

  static String _noKey() =>
    'Add your Claude API key in the Me tab → Settings to chat with Morni! '
    'Get a free key at console.anthropic.com';

  static String _error(int code) =>
    'Morni is having a little trouble (error $code). Check your API key in Settings.';
}

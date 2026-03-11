import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'storage_service.dart';

class AudioService {
  static final _tts = FlutterTts();
  static bool _ready = false;
  static bool _speaking = false;

  // ── BCP-47 language codes for each language code ─────────
  static const Map<String, String> _ttsLang = {
    'hi': 'hi-IN',
    'mr': 'mr-IN',
    'gu': 'gu-IN',
    'pa': 'pa-IN',
    'ur': 'ur-PK',
  };

  static Future<void> init() async {
    await _tts.awaitSpeakCompletion(true);
    _tts.setStartHandler(() => _speaking = true);
    _tts.setCompletionHandler(() => _speaking = false);
    _tts.setCancelHandler(() => _speaking = false);
    _tts.setErrorHandler((_) => _speaking = false);
    _ready = true;
  }

  static bool get isSpeaking => _speaking;

  /// Speak the given text in the target language (romanisation or native).
  /// Pass [nativeScript] true to use the script text (better pronunciation).
  static Future<void> speak(String text, {String langCode = 'hi', bool slow = false}) async {
    if (!_ready) await init();
    if (_speaking) await _tts.stop();

    final ttsLang = _ttsLang[langCode] ?? 'hi-IN';
    final speed = slow ? 0.6 : StorageService.getAudioSpeed();

    await _tts.setLanguage(ttsLang);
    await _tts.setSpeechRate(speed);
    await _tts.setPitch(1.0);
    await _tts.speak(text);
  }

  /// Speak native script (better quality pronunciation)
  static Future<void> speakNative(String script, String langCode) async {
    await speak(script, langCode: langCode);
  }

  static Future<void> stop() async {
    if (_speaking) await _tts.stop();
  }

  /// Check if a language is available on the device
  static Future<bool> isLanguageAvailable(String langCode) async {
    final ttsLang = _ttsLang[langCode] ?? 'hi-IN';
    try {
      final result = await _tts.isLanguageAvailable(ttsLang);
      return result == 1 || result == true;
    } catch (_) {
      return false;
    }
  }

  static Future<List<dynamic>> getAvailableLanguages() async {
    try {
      return await _tts.getLanguages as List;
    } catch (_) {
      return [];
    }
  }
}

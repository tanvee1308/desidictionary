import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists all user data across sessions.
class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get _p {
    assert(_prefs != null, 'StorageService.init() must be called first');
    return _prefs!;
  }

  // ── User profile ──────────────────────────────────────────
  static Future<void> saveUser(Map<String, dynamic> user) async {
    await _p.setString('user', jsonEncode(user));
  }

  static Map<String, dynamic>? loadUser() {
    final s = _p.getString('user');
    if (s == null) return null;
    return jsonDecode(s) as Map<String, dynamic>;
  }

  static Future<void> clearUser() => _p.remove('user');

  // ── Progress: completed lessons ───────────────────────────
  /// Key: "lang_stage_lesson" e.g. "hi_3_7"
  static Future<void> markLessonComplete(String lang, int stage, int lesson) async {
    final key = 'done_${lang}_${stage}_$lesson';
    await _p.setBool(key, true);
  }

  static bool isLessonDone(String lang, int stage, int lesson) =>
    _p.getBool('done_${lang}_${stage}_$lesson') ?? false;

  /// Returns count of completed lessons for a stage
  static int stageProgress(String lang, int stage, int totalLessons) {
    int count = 0;
    for (int i = 1; i <= totalLessons; i++) {
      if (isLessonDone(lang, stage, i)) count++;
    }
    return count;
  }

  // ── Words learned count ───────────────────────────────────
  static Future<void> saveWords(int count) => _p.setInt('words', count);
  static int loadWords() => _p.getInt('words') ?? 58;

  // ── Badges ────────────────────────────────────────────────
  static Future<void> saveBadges(Set<String> badges) async {
    await _p.setStringList('badges', badges.toList());
  }

  static Set<String> loadBadges() =>
    (_p.getStringList('badges') ?? ['first_word', 'words_50']).toSet();

  // ── Streak ────────────────────────────────────────────────
  static Future<void> recordSession() async {
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month}-${today.day}';
    final lastStr = _p.getString('last_session') ?? '';
    if (lastStr == todayStr) return;
    final streak = _p.getInt('streak') ?? 1;
    final yesterday = today.subtract(const Duration(days: 1));
    final yStr = '${yesterday.year}-${yesterday.month}-${yesterday.day}';
    final newStreak = lastStr == yStr ? streak + 1 : 1;
    await _p.setInt('streak', newStreak);
    await _p.setString('last_session', todayStr);
  }

  static int loadStreak() => _p.getInt('streak') ?? 1;

  // ── Morni conversation history per scenario ───────────────
  static Future<void> saveMorniHistory(String scenarioId, List<Map<String, String>> msgs) async {
    await _p.setString('morni_$scenarioId', jsonEncode(msgs));
  }

  static List<Map<String, String>> loadMorniHistory(String scenarioId) {
    final s = _p.getString('morni_$scenarioId');
    if (s == null) return [];
    final raw = jsonDecode(s) as List;
    return raw.map((e) => Map<String, String>.from(e as Map)).toList();
  }

  // ── Settings ──────────────────────────────────────────────
  static Future<void> setShowScript(bool v) => _p.setBool('show_script', v);
  static bool getShowScript() => _p.getBool('show_script') ?? false;

  static Future<void> setAudioSpeed(double v) => _p.setDouble('audio_speed', v);
  static double getAudioSpeed() => _p.getDouble('audio_speed') ?? 0.85;
}

  // ── API key ───────────────────────────────────────────────
  static Future<void> saveApiKey(String key) => _p.setString('api_key', key);
  static String loadApiKey() => _p.getString('api_key') ?? '';

  // ── Audio speed ───────────────────────────────────────────
  static Future<void> saveAudioSpeed(double s) => _p.setDouble('audio_speed', s);
  static double getAudioSpeed() => _p.getDouble('audio_speed') ?? 0.85;

  // ── Streak ─────────────────────────────────────────────────
  static Future<void> recordSession() async {
    final now = DateTime.now();
    final lastStr = _p.getString('last_session') ?? '';
    if (lastStr.isNotEmpty) {
      final last = DateTime.parse(lastStr);
      final diff = now.difference(last).inDays;
      if (diff == 1) {
        final cur = _p.getInt('streak') ?? 1;
        await _p.setInt('streak', cur + 1);
      } else if (diff > 1) {
        await _p.setInt('streak', 1);
      }
    } else {
      await _p.setInt('streak', 1);
    }
    await _p.setString('last_session', now.toIso8601String());
  }
  static int loadStreak() => _p.getInt('streak') ?? 1;

  // ── Onboarding seen ────────────────────────────────────────
  static Future<void> markOnboardingSeen() => _p.setBool('onboarding_seen', true);
  static bool hasSeenOnboarding() => _p.getBool('onboarding_seen') ?? false;
}

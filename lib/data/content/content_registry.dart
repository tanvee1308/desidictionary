import '../models/content_model.dart';

/// Central registry — returns stages for any language.
/// Stub implementation: 40 stages × 20 lessons with placeholder content.
class ContentRegistry {
  static Map<int, Stage> forLang(String langCode) {
    return {
      for (int n = 1; n <= 40; n++) n: _stageAt(n),
    };
  }

  static Stage _stageAt(int n) {
    final meta = kStageMetadata[n - 1];
    return Stage(
      number: n,
      title: meta.$2,
      cefr: meta.$3,
      icon: meta.$4,
      colorHex: meta.$5,
      lessons: List.generate(20, (i) => Lesson(
        number: i + 1,
        title: '${meta.$2} — Lesson ${i + 1}',
        phrases: const [],
      )),
    );
  }

  static Stage? stageFor(String langCode, int stageNum) => forLang(langCode)[stageNum];

  static Lesson? lessonFor(String langCode, int stage, int lesson) {
    final s = stageFor(langCode, stage);
    if (s == null) return null;
    final idx = lesson - 1;
    if (idx < 0 || idx >= s.lessons.length) return null;
    return s.lessons[idx];
  }
}

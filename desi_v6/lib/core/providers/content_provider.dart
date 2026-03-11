import 'package:flutter/material.dart';
import '../../data/content/content_registry.dart';
import '../../data/models/content_model.dart';
import '../services/storage_service.dart';

/// Tracks lesson completion progress per user per language.
/// Content always uses the currently-active language (user.langCode).
class ContentProvider extends ChangeNotifier {
  String _langCode = 'hi';

  void setLanguage(String code) {
    if (_langCode == code) return;
    _langCode = code;
    notifyListeners();
  }

  String get langCode => _langCode;

  Stage? getStage(int n) => ContentRegistry.stageFor(_langCode, n);
  Lesson? getLesson(int stage, int lesson) => ContentRegistry.lessonFor(_langCode, stage, lesson);

  /// How many lessons done in a stage (0–20)
  int stageDoneCount(int stageNum) {
    final s = getStage(stageNum);
    if (s == null) return 0;
    return StorageService.stageProgress(_langCode, stageNum, s.lessons.length);
  }

  double stageProgressFraction(int stageNum) {
    final s = getStage(stageNum);
    if (s == null) return 0.0;
    return stageDoneCount(stageNum) / s.lessons.length;
  }

  bool isLessonDone(int stage, int lesson) =>
    StorageService.isLessonDone(_langCode, stage, lesson);

  Future<void> markDone(int stage, int lesson) async {
    await StorageService.markLessonComplete(_langCode, stage, lesson);
    notifyListeners();
  }

  /// Next unfinished lesson across all stages
  ({int stage, int lesson})? get nextLesson {
    for (int s = 1; s <= 40; s++) {
      final st = getStage(s);
      if (st == null) continue;
      for (int l = 1; l <= st.lessons.length; l++) {
        if (!isLessonDone(s, l)) return (stage: s, lesson: l);
      }
    }
    return null;
  }

  int get totalWordsUnlocked {
    int count = 0;
    for (int s = 1; s <= 40; s++) {
      for (int l = 1; l <= 20; l++) {
        if (isLessonDone(s, l)) count += 10;
      }
    }
    return count;
  }
}

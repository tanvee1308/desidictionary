import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/content/content_registry.dart';
import '../../data/models/content_model.dart';
import '../services/storage_service.dart';

/// Tracks lesson completion progress per user per language.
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

  /// Stream of approved phrases for a lesson from Firestore (admin-generated content).
  /// Returns empty stream if Firebase is not initialized (app runs without config).
  Stream<List<Phrase>> streamApprovedPhrases(int stage, int lesson) {
    if (Firebase.apps.isEmpty) {
      return Stream.value([]);
    }
    return FirebaseFirestore.instance
        .collection('content')
        .doc(_langCode)
        .collection('stages')
        .doc(stage.toString())
        .collection('lessons')
        .doc(lesson.toString())
        .collection('phrases')
        .where('status', isEqualTo: 'approved')
        .orderBy('order', descending: false)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              final m = d.data();
              final t = m['type'] as String? ?? 'normal';
              PType type = PType.normal;
              if (t == 'culture') type = PType.culture;
              if (t == 'nuance') type = PType.nuance;
              if (t == 'pron') type = PType.pron;
              return Phrase(
                r: m['r'] as String? ?? '',
                n: m['n'] as String? ?? '',
                e: m['e'] as String? ?? '',
                nuance: m['nuance'] as String?,
                ctx: null,
                type: type,
              );
            }).toList());
  }
}

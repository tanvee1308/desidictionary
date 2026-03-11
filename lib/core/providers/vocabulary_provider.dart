// vocabulary_provider.dart
import 'package:flutter/material.dart';
import '../../data/models/word_model.dart';
import '../../data/languages/hindi_data.dart';
import '../../data/languages/all_languages_data.dart';

class VocabularyProvider extends ChangeNotifier {
  final Map<String, List<VocabStage>> _allStages = {
    'Hindi': hindiStages,
    'Gujarati': gujaratiStages,
    'Marathi': marathiStages,
    'Punjabi': punjabiStages,
    'Urdu': urduStages,
  };

  final Map<String, Set<String>> _completedWords = {}; // stageKey -> wordIds
  final Map<String, bool> _completedStages = {}; // stageKey -> bool

  List<VocabStage> getStagesForLanguage(String language) =>
      _allStages[language] ?? [];

  Set<String> getCompletedWords(String language, int stageId) =>
      _completedWords['${language}_$stageId'] ?? {};

  bool isStageComplete(String language, int stageId) =>
      _completedStages['${language}_$stageId'] ?? false;

  void markWordLearned(String language, int stageId, String wordId) {
    final key = '${language}_$stageId';
    _completedWords[key] = {...(_completedWords[key] ?? {}), wordId};
    notifyListeners();
  }

  void completeStage(String language, int stageId) {
    _completedStages['${language}_$stageId'] = true;
    notifyListeners();
  }

  int totalWordsLearned(String language) {
    return _completedWords.entries
        .where((e) => e.key.startsWith(language))
        .fold(0, (sum, e) => sum + e.value.length);
  }

  int completedStageCount(String language) {
    return _completedStages.entries
        .where((e) => e.key.startsWith(language) && e.value)
        .length;
  }

  double progressForLanguage(String language) {
    final stages = _allStages[language] ?? [];
    if (stages.isEmpty) return 0;
    return completedStageCount(language) / stages.length;
  }
}

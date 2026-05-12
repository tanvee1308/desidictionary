import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class UserState {
  final String name;
  final String email;
  final String langCode;
  final String langName;
  final String path;         // 'speak' | 'full'
  final int words;
  final int streak;
  final Set<String> badges;

  const UserState({
    required this.name,
    required this.email,
    required this.langCode,
    required this.langName,
    required this.path,
    this.words = 0,
    this.streak = 1,
    this.badges = const {'first_word'},
  });

  UserState copyWith({String? name, String? email, String? langCode, String? langName, String? path, int? words, int? streak, Set<String>? badges}) => UserState(
    name: name ?? this.name, email: email ?? this.email,
    langCode: langCode ?? this.langCode, langName: langName ?? this.langName,
    path: path ?? this.path, words: words ?? this.words,
    streak: streak ?? this.streak, badges: badges ?? this.badges,
  );

  Map<String, dynamic> toJson() => {
    'name':name,'email':email,'langCode':langCode,'langName':langName,
    'path':path,'words':words,'streak':streak,'badges':badges.toList(),
  };

  factory UserState.fromJson(Map<String, dynamic> j) => UserState(
    name: j['name'] as String, email: j['email'] as String? ?? '',
    langCode: j['langCode'] as String, langName: j['langName'] as String,
    path: j['path'] as String? ?? 'speak',
    words: j['words'] as int? ?? 0, streak: j['streak'] as int? ?? 1,
    badges: Set<String>.from(j['badges'] as List? ?? ['first_word']),
  );
}

// ── Level system ─────────────────────────────────────────────
class Level {
  final int n;
  final String label;
  final int wordsNeeded;
  const Level({required this.n, required this.label, required this.wordsNeeded});
}

const kLevels = [
  Level(n:1, label:'Getting Started',   wordsNeeded:0),
  Level(n:2, label:'Finding Your Voice', wordsNeeded:50),
  Level(n:3, label:'Everyday Chat',     wordsNeeded:150),
  Level(n:4, label:'Confident Speaker', wordsNeeded:300),
  Level(n:5, label:'Fluent',            wordsNeeded:600),
  Level(n:6, label:'Heritage Pro',      wordsNeeded:1000),
];

Level currentLevel(int words) {
  Level lv = kLevels.first;
  for (final l in kLevels) { if (words >= l.wordsNeeded) lv = l; }
  return lv;
}

Level? nextLevel(int words) {
  for (final l in kLevels) { if (words < l.wordsNeeded) return l; }
  return null;
}

double levelProgress(int words) {
  final lv = currentLevel(words);
  final nxt = nextLevel(words);
  if (nxt == null) return 1.0;
  return ((words - lv.wordsNeeded) / (nxt.wordsNeeded - lv.wordsNeeded)).clamp(0.0, 1.0);
}

class UserProvider extends ChangeNotifier {
  UserState? _user;
  UserState? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<void> loadFromStorage() async {
    final data = StorageService.loadUser();
    if (data != null) {
      _user = UserState.fromJson(data);
      notifyListeners();
    }
  }

  Future<void> signIn(UserState u) async {
    _user = u;
    await StorageService.saveUser(u.toJson());
    await StorageService.recordSession();
    notifyListeners();
  }

  Future<void> signOut() async {
    await StorageService.clearUser();
    _user = null;
    notifyListeners();
  }

  bool hasBadge(String id) => _user?.badges.contains(id) ?? false;

  /// Add XP (10 XP = 1 word for progress).
  Future<void> addXp(int xp) async => addWords(xp ~/ 10);

  Future<void> addWords(int count) async {
    if (_user == null) return;
    final newWords = _user!.words + count;
    final newBadges = Set<String>.from(_user!.badges);
    if (newWords >= 1) newBadges.add('first_word');
    if (newWords >= 50) newBadges.add('words_50');
    if (newWords >= 100) newBadges.add('words_100');
    if (newWords >= 250) newBadges.add('words_250');
    _user = _user!.copyWith(words: newWords, badges: newBadges);
    await StorageService.saveWords(newWords);
    await StorageService.saveBadges(newBadges);
    notifyListeners();
  }

  Future<void> earnBadge(String id) async {
    if (_user == null || _user!.badges.contains(id)) return;
    final badges = Set<String>.from(_user!.badges)..add(id);
    _user = _user!.copyWith(badges: badges);
    await StorageService.saveBadges(badges);
    notifyListeners();
  }

  Future<void> updatePath(String path) async {
    if (_user == null) return;
    _user = _user!.copyWith(path: path);
    await StorageService.saveUser(_user!.toJson());
    notifyListeners();
  }

  Future<void> switchLang(String code, String name) async {
    if (_user == null) return;
    _user = _user!.copyWith(langCode: code, langName: name);
    await StorageService.saveUser(_user!.toJson());
    notifyListeners();
  }

  Future<void> updateStreak() async {
    await StorageService.recordSession();
    final streak = StorageService.loadStreak();
    if (_user != null && streak > _user!.streak) {
      _user = _user!.copyWith(streak: streak);
      notifyListeners();
    }
  }
}

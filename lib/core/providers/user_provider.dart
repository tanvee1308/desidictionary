import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../constants/app_constants.dart';

class UserProvider extends ChangeNotifier {
  UserModel _user = UserModel.empty;

  UserModel get user => _user;
  int get xp => _user.xp;
  int get streak => _user.streakDays;
  String get level => _user.level;
  int get levelProgress => _user.levelProgress;

  void setName(String name) {
    _user = _user.copyWith(name: name);
    notifyListeners();
  }

  void setLanguage(String lang) {
    final langs = List<String>.from(_user.languages);
    if (!langs.contains(lang)) langs.add(lang);
    _user = _user.copyWith(selectedLanguage: lang, languages: langs);
    notifyListeners();
  }

  void addXp(int amount) {
    _user = _user.copyWith(xp: _user.xp + amount);
    notifyListeners();
  }

  void incrementStreak() {
    final now = DateTime.now();
    final last = _user.lastActiveDate;
    int newStreak = _user.streakDays;

    if (last == null) {
      newStreak = 1;
    } else {
      final diff = now.difference(last).inDays;
      if (diff == 1) {
        newStreak += 1;
      } else if (diff > 1) {
        newStreak = 1;
      }
    }

    _user = _user.copyWith(streakDays: newStreak, lastActiveDate: now);
    notifyListeners();
  }

  void earnBadge(String badgeId) {
    if (!_user.earnedBadges.contains(badgeId)) {
      final badges = List<String>.from(_user.earnedBadges)..add(badgeId);
      _user = _user.copyWith(earnedBadges: badges);
      notifyListeners();
    }
  }

  void recordMorniSession() {
    _user = _user.copyWith(morniSessions: _user.morniSessions + 1);
    addXp(AppConstants.xpPerMorniSession);
    notifyListeners();
  }

  void recordHandwriting() {
    _user = _user.copyWith(handwritingPractices: _user.handwritingPractices + 1);
    addXp(AppConstants.xpPerHandwriting);
    notifyListeners();
  }

  bool hasBadge(String badgeId) => _user.earnedBadges.contains(badgeId);

  bool get needsStreak7Badge => _user.streakDays >= 7 && !hasBadge(AppConstants.badgeStreak7);
  bool get needsStreak30Badge => _user.streakDays >= 30 && !hasBadge(AppConstants.badgeStreak30);
  bool get needsMorni10Badge => _user.morniSessions >= 10 && !hasBadge(AppConstants.badgeMorni10);
}

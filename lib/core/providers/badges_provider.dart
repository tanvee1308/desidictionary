// badges_provider.dart
import 'package:flutter/material.dart';
import '../../data/models/badge_model.dart';

class BadgesProvider extends ChangeNotifier {
  List<BadgeModel> get allBadges => allBadgesConst;
  final List<BadgeModel> allBadgesConst = allBadges;
}

// leaderboard_provider.dart (separate file concept, combined here)
class LeaderboardEntry {
  final String id;
  final String name;
  final String avatar;
  final int xp;
  final int streak;
  final String language;
  final int rank;

  const LeaderboardEntry({
    required this.id,
    required this.name,
    required this.avatar,
    required this.xp,
    required this.streak,
    required this.language,
    required this.rank,
  });
}

class LeaderboardProvider extends ChangeNotifier {
  final List<LeaderboardEntry> _weekly = [
    const LeaderboardEntry(id: '1', name: 'Priya S.', avatar: '🌸', xp: 2450, streak: 21, language: 'Hindi', rank: 1),
    const LeaderboardEntry(id: '2', name: 'Arjun K.', avatar: '⚡', xp: 2310, streak: 14, language: 'Gujarati', rank: 2),
    const LeaderboardEntry(id: '3', name: 'Simran B.', avatar: '🌙', xp: 2100, streak: 30, language: 'Punjabi', rank: 3),
    const LeaderboardEntry(id: '4', name: 'Meera V.', avatar: '🌿', xp: 1890, streak: 9, language: 'Marathi', rank: 4),
    const LeaderboardEntry(id: '5', name: 'Zara A.', avatar: '🌹', xp: 1750, streak: 12, language: 'Urdu', rank: 5),
    const LeaderboardEntry(id: '6', name: 'Rohan M.', avatar: '🔥', xp: 1640, streak: 7, language: 'Hindi', rank: 6),
    const LeaderboardEntry(id: '7', name: 'Anjali P.', avatar: '🦋', xp: 1520, streak: 5, language: 'Gujarati', rank: 7),
    const LeaderboardEntry(id: '8', name: 'Kunal S.', avatar: '🎯', xp: 1380, streak: 8, language: 'Hindi', rank: 8),
    const LeaderboardEntry(id: '9', name: 'Divya R.', avatar: '💫', xp: 1200, streak: 3, language: 'Marathi', rank: 9),
    const LeaderboardEntry(id: 'you', name: 'You', avatar: '🌱', xp: 850, streak: 4, language: 'Hindi', rank: 10),
  ];

  List<LeaderboardEntry> get weekly => _weekly;

  final List<LeaderboardChallenge> challenges = const [
    LeaderboardChallenge(
      id: 'c1',
      title: '100 Words Sprint',
      description: 'Learn 100 words in 7 days',
      emoji: '🏃',
      xpReward: 500,
      daysLeft: 4,
      participants: 234,
    ),
    LeaderboardChallenge(
      id: 'c2',
      title: 'Festival Vocab',
      description: 'Learn all Diwali phrases before the week ends',
      emoji: '🪔',
      xpReward: 300,
      daysLeft: 6,
      participants: 189,
    ),
    LeaderboardChallenge(
      id: 'c3',
      title: 'Streak Master',
      description: 'Keep your streak alive for 14 days',
      emoji: '🔥',
      xpReward: 400,
      daysLeft: 10,
      participants: 412,
    ),
  ];
}

class LeaderboardChallenge {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final int xpReward;
  final int daysLeft;
  final int participants;

  const LeaderboardChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.xpReward,
    required this.daysLeft,
    required this.participants,
  });
}

// festivals_provider.dart
import '../../data/models/festival_model.dart';

class FestivalsProvider extends ChangeNotifier {
  final Set<String> _completedFestivals = {};
  
  List<FestivalModel> get allFestivals => allFestivalsList;
  final List<FestivalModel> allFestivalsList = allFestivals;

  bool isCompleted(String festivalId) => _completedFestivals.contains(festivalId);

  void markComplete(String festivalId) {
    _completedFestivals.add(festivalId);
    notifyListeners();
  }
}

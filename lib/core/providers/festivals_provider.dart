import 'package:flutter/material.dart';
import '../../data/models/festival_model.dart';

class FestivalsProvider extends ChangeNotifier {
  final Set<String> _completedFestivals = {};

  List<FestivalModel> get festivals => allFestivals;

  bool isCompleted(String festivalId) => _completedFestivals.contains(festivalId);

  void markComplete(String festivalId) {
    _completedFestivals.add(festivalId);
    notifyListeners();
  }

  int get completedCount => _completedFestivals.length;
}

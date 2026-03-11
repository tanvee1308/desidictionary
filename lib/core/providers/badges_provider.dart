import 'package:flutter/material.dart';
import '../../data/models/badge_model.dart';

class BadgesProvider extends ChangeNotifier {
  /// Expose the static list of all badges from the data model.
  List<BadgeModel> get allBadges => allBadgesData;
}

/// Alias for the constant list defined in [badge_model.dart],
/// renamed to avoid any confusion between provider and data.
const List<BadgeModel> allBadgesData = allBadges;

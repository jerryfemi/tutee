import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// Saves learner progress and review cards in the browser's local storage.
/// Swap the body of these methods for Firestore once auth is set up;
/// the rest of the app only talks to this class.
class ProgressRepository {
  static const _progressKey = 'tutee.progress';
  static const _cardsKey = 'tutee.cards';

  Future<UserProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_progressKey);
    if (raw == null) return const UserProgress();
    return UserProgress.fromJson(jsonDecode(raw) as Json);
  }

  Future<void> saveProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progressKey, jsonEncode(progress.toJson()));
  }

  Future<List<VocabCard>> loadCards() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cardsKey);
    if (raw == null) return const [];
    return parseList(jsonDecode(raw), VocabCard.fromJson);
  }

  Future<void> saveCards(List<VocabCard> cards) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _cardsKey,
      jsonEncode(cards.map((c) => c.toJson()).toList()),
    );
  }
}

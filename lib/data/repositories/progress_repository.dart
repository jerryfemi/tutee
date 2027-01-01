import '../models/models.dart';
import 'saved_value.dart';

/// Saves learner progress and review cards on the device (the browser's local
/// storage on the web). Swap the body of these methods for the backend once
/// there are accounts; the rest of the app only talks to this class.
class ProgressRepository {
  static final _progress = SavedValue<UserProgress>(
    'tutee.progress',
    (json) => UserProgress.fromJson(json! as Json),
  );

  static final _cards = SavedValue<List<VocabCard>>(
    'tutee.cards',
    (json) => parseList(json! as List, VocabCard.fromJson),
  );

  Future<UserProgress> loadProgress() async =>
      await _progress.load() ?? const UserProgress();

  Future<void> saveProgress(UserProgress progress) =>
      _progress.save(progress.toJson());

  Future<List<VocabCard>> loadCards() async => await _cards.load() ?? const [];

  Future<void> saveCards(List<VocabCard> cards) =>
      _cards.save(cards.map((c) => c.toJson()).toList());
}

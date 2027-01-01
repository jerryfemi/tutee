import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One thing that is saved on the device, with a second copy of its last good
/// save. A save that can't be read must never lock the learner out, so then the
/// copy is opened.
class SavedValue<T> {
  const SavedValue(this.key, this._fromJson);

  final String key;

  /// Throws when the JSON isn't what this app saves.
  final T Function(Object? json) _fromJson;

  /// The second copy.
  String get backupKey => '$key.backup';

  /// A save that couldn't be read, put aside so that nothing is lost for good.
  String get unreadableKey => '$key.unreadable';

  /// Null when nothing was saved, or when neither copy can be read.
  Future<T?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.get(key);
    final value = _read(saved);
    if (value != null) {
      // Saves made before there was a second copy get one now.
      await _keep(prefs, saved! as String);
      return value;
    }
    if (saved != null) await prefs.setString(unreadableKey, '$saved');

    final backup = prefs.get(backupKey);
    final restored = _read(backup);
    if (restored != null) await prefs.setString(key, backup! as String);
    return restored;
  }

  Future<void> save(Object json) async {
    final prefs = await SharedPreferences.getInstance();
    final text = jsonEncode(json);
    await prefs.setString(key, text);
    // Only a save that reads back may replace the good copy.
    if (_read(text) != null) await _keep(prefs, text);
  }

  Future<void> _keep(SharedPreferences prefs, String text) async {
    if (prefs.get(backupKey) != text) await prefs.setString(backupKey, text);
  }

  T? _read(Object? saved) {
    if (saved is! String) return null;
    try {
      return _fromJson(jsonDecode(saved));
    } catch (e) {
      // Errors too: a wrong type inside the JSON is a TypeError.
      debugPrint('$key can\'t be read: $e');
      return null;
    }
  }
}

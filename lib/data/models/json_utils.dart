/// Small helpers for hand-written fromJson/toJson code.
/// We avoid code generation (freezed/json_serializable) for now so the
/// project builds with plain `flutter run` and no build_runner step.
library;

typedef Json = Map<String, dynamic>;

List<T> parseList<T>(Object? raw, T Function(Json json) fromJson) {
  if (raw is! List) return <T>[];
  return raw.whereType<Map>().map((e) => fromJson(Json.from(e))).toList();
}

List<String> parseStringList(Object? raw) {
  if (raw is! List) return const <String>[];
  return raw.map((e) => e.toString()).toList();
}

T parseEnum<T extends Enum>(List<T> values, Object? raw, T fallback) {
  for (final v in values) {
    if (v.name == raw) return v;
  }
  return fallback;
}

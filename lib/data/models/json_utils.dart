typedef Json = Map<String, dynamic>;

/// Decodes a JSON list of objects, e.g. the saved review cards.
List<T> parseList<T>(Object? raw, T Function(Json json) fromJson) {
  if (raw is! List) return <T>[];
  return raw.whereType<Map>().map((e) => fromJson(Json.from(e))).toList();
}

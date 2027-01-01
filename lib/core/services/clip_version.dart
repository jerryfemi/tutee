/// A short fingerprint of a recording (FNV-1a), so that a phone can tell when
/// one it has was recorded again. Each unit's `mouths.json` lists one for every
/// recording, made by tool/voice/mouth_file.dart.
String clipVersion(List<int> bytes) {
  var hash = 0x811c9dc5;
  for (final byte in bytes) {
    hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
  }
  return hash.toRadixString(16).padLeft(8, '0');
}

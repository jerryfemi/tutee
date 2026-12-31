/// Where Pompon's recordings are. A folder is named by level and unit, such as
/// `a2/u01`, in the app, online and on the phone.
abstract final class AudioPlace {
  static const _root = 'assets/audio/';

  /// The folder of the unit called [unitId], such as "a2-u01".
  static String folderOf(String unitId) => unitId.replaceFirst('-', '/');

  /// A1 comes with the app. Later levels are downloaded, so the app stays
  /// small enough to install.
  static bool isInApp(String folder) =>
      !folder.startsWith(RegExp('(a2|b[12]|c[12])/'));

  /// Splits "assets/audio/a2/u01/cafe.mp3" into its folder and its name.
  static ({String folder, String name}) of(String asset) {
    final path = asset.startsWith(_root)
        ? asset.substring(_root.length)
        : asset;
    final slash = path.lastIndexOf('/');
    return (
      folder: slash < 0 ? '' : path.substring(0, slash),
      name: path.substring(slash + 1),
    );
  }
}

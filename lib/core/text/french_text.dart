/// French puts a space before `? ! : ;` and inside « guillemets ». A normal
/// space lets the mark wrap onto its own line, so we swap in a non-breaking
/// one. Content files can then be typed with ordinary spaces.
extension FrenchText on String {
  static const _nbsp = '\u00A0';
  static final _beforeMark = RegExp(r' +(?=[?!:;»])');
  static final _afterQuote = RegExp(r'« +');

  String get withFrenchSpacing =>
      replaceAll(_beforeMark, _nbsp).replaceAll(_afterQuote, '«$_nbsp');
}

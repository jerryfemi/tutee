import 'package:tutee/core/services/notification_service.dart';

/// A phone that says yes or no, and remembers what was planned.
class FakeNotifications extends NotificationService {
  FakeNotifications({this.isSupported = true, this.allows = true});

  @override
  final bool isSupported;

  bool allows;
  int asked = 0;
  List<Notice> planned = [];

  @override
  Future<bool> ask() async {
    asked++;
    return allows;
  }

  @override
  Future<bool> isAllowed() async => allows;

  @override
  Future<void> replaceAll(List<Notice> notices) async => planned = notices;
}

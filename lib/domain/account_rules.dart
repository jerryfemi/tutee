/// What an account needs. The backend checks again (step 6.2).
abstract final class AccountRules {
  static const shortestPassword = 8;

  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  /// What to fix, in a friendly line. Null when it is fine.
  static String? emailProblem(String email) => switch (email.trim()) {
    '' => 'We need your email.',
    final typed when !_email.hasMatch(typed) => 'That email looks unfinished.',
    _ => null,
  };

  static String? newPasswordProblem(String password) =>
      password.length < shortestPassword
      ? 'Use at least $shortestPassword characters.'
      : null;
}

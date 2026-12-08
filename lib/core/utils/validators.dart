class Validators {
  static String? email(String? value) {
    final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return pattern.hasMatch(value?.trim() ?? '')
        ? null
        : 'Enter a valid email address.';
  }

  static String? password(String? value) {
    return (value ?? '').isEmpty ? 'Enter your password.' : null;
  }
}

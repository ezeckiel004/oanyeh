/// Pure validation helpers for auth input fields.
abstract final class AuthInputValidators {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _phoneE164Regex = RegExp(r'^\+[1-9]\d{6,14}$');
  static final RegExp _otpSixDigitsRegex = RegExp(r'^\d{6}$');

  static bool isValidEmail(String raw) => _emailRegex.hasMatch(raw.trim());

  static bool isValidOptionalPhoneE164(String raw) {
    final trimmed = raw.trim();
    return trimmed.isEmpty || _phoneE164Regex.hasMatch(trimmed);
  }

  static bool isValidOtpCode(String raw) =>
      _otpSixDigitsRegex.hasMatch(raw.trim());
}

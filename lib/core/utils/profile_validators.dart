/// Shared validation for profile fields (sign-up and edit profile).
/// Use with l10n in UI for error messages.
class ProfileValidators {
  ProfileValidators._();

  static const int maxNameLength = 50;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 15;

  static bool isFirstNameValid(String? value) {
    if (value == null || value.trim().isEmpty) return false;
    return value.trim().length <= maxNameLength;
  }

  static bool isLastNameValid(String? value) {
    if (value == null || value.trim().isEmpty) return false;
    return value.trim().length <= maxNameLength;
  }

  static bool isPhoneValid(String? value) {
    if (value == null || value.trim().isEmpty) return false;
    final digits = value.replaceAll(RegExp(r'[^\d+]'), '');
    if (digits.startsWith('+')) {
      return digits.length >= minPhoneLength + 1 && digits.length <= maxPhoneLength + 1;
    }
    return digits.length >= minPhoneLength && digits.length <= maxPhoneLength;
  }

  static bool isAddressValid(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  static bool isEmailValid(String? value) {
    if (value == null || value.trim().isEmpty) return false;
    return value.contains('@') && value.contains('.');
  }
}

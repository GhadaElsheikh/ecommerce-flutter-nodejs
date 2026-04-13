class AppRegex {
  AppRegex._();
  static final hasUppercase = RegExp(r'^(?=.*[A-Z])');
  static final hasNumber = RegExp(r'^(?=.*\d)');
  static final hasSpecialCharacter = RegExp(r'^(?=.*[@$!%*?&#])');
  static final hasLowercase = RegExp(r'^(?=.*[a-z])');
}

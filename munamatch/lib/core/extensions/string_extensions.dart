extension StringExtension on String {
  String get capitalizeByWord {
    if (trim().isEmpty) return '';
    return split(' ')
        .map((e) => "${e[0].toUpperCase()}${e.substring(1).toLowerCase()}")
        .join(" ");
  }

  String get sentenceCase {
    if (trim().isEmpty) return '';
    return split('.')
        .map((e) => "${e[0].toUpperCase()}${e.substring(1).toLowerCase()}")
        .join("");
  }

  String get extractFromKey =>
      replaceAll("[<'", '').replaceAll("'>]", '').split(":").first;

  bool get isValidEmail {
    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegExp.hasMatch(this);
  }

  bool validatePassword() {
    return length >= 8 &&
        RegExp(r'[A-Z]').hasMatch(this) &&
        RegExp(r'[0-9]').hasMatch(this) &&
        RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(this);
  }
}

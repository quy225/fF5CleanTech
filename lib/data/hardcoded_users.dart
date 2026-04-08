/// Tài khoản demo cố định — không API theo yêu cầu.
abstract final class HardcodedUsers {
  static const password = '123456';

  static const Map<String, String> _accounts = {
    'ngan': password,
    'quy': password,
    'hoai': password,
    'toan': password,
    'vu': password,
  };

  /// key: username thường (lower). value: tên hiển thị.
  static const Map<String, String> displayNames = {
    'ngan': 'Ngân',
    'quy': 'Quý',
    'hoai': 'Hoài',
    'toan': 'Toàn',
    'vu': 'Vũ',
  };

  static bool validate(String rawUsername, String rawPassword) {
    final u = rawUsername.trim().toLowerCase();
    return _accounts[u] == rawPassword;
  }

  static String? normalizeUsername(String raw) {
    final u = raw.trim().toLowerCase();
    return _accounts.containsKey(u) ? u : null;
  }

  static String displayNameFor(String normalizedUsername) {
    return displayNames[normalizedUsername] ?? normalizedUsername;
  }

  static String demoEmail(String normalizedUsername) => '$normalizedUsername@timnuocsach.demo';

  static List<String> get demoUsernames => _accounts.keys.toList();
}

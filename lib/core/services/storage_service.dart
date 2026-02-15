class StorageService {
  final Map<String, String> _store = <String, String>{};

  Future<void> saveToken(String token) async {
    _store['token'] = token;
  }

  Future<void> saveUserId(String id) async {
    _store['userId'] = id;
  }

  Future<void> saveUserEmail(String email) async {
    _store['userEmail'] = email;
  }

  Future<void> saveUserFullName(String fullName) async {
    _store['userFullName'] = fullName;
  }

  Future<void> setLoggedIn(bool value) async {
    _store['loggedIn'] = value.toString();
  }

  String? get token => _store['token'];
  String? get userId => _store['userId'];
  String? get userEmail => _store['userEmail'];
  String? get userFullName => _store['userFullName'];
  bool get isLoggedIn => _store['loggedIn'] == 'true';
}

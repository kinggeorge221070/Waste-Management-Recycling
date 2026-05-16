import 'package:hive/hive.dart';

import '../database/hive_database.dart';

class AuthService {
  Future<String?> login(String email, String password) async {
    final account = Hive.box<Map>(HiveDatabase.authAccountBoxName).get(email);
    if (account == null || account['password'] != password) {
      throw Exception('Invalid email or password.');
    }
    await _storeLocalSession(email);
    return email;
  }

  Future<String?> register(String email, String password) async {
    final box = Hive.box<Map>(HiveDatabase.authAccountBoxName);
    if (box.containsKey(email)) {
      throw Exception('An account with this email already exists.');
    }
    await _storeLocalAccount(email, password);
    await _storeLocalSession(email);
    return email;
  }

  Future<void> signOut() async {
    final sessionBox = Hive.box<String>(HiveDatabase.sessionBoxName);
    await sessionBox.clear();
  }

  String? currentUserEmail() {
    final sessionBox = Hive.box<String>(HiveDatabase.sessionBoxName);
    return sessionBox.get('current');
  }

  Future<void> _storeLocalAccount(String email, String password) async {
    final box = Hive.box<Map>(HiveDatabase.authAccountBoxName);
    await box.put(email, {'password': password});
  }

  Future<void> _storeLocalSession(String email) async {
    final sessionBox = Hive.box<String>(HiveDatabase.sessionBoxName);
    await sessionBox.put('current', email);
  }
}

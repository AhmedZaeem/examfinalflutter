import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String authBoxName = 'authBox';

  static Future<void> init() async {
    var box = await Hive.openBox(authBoxName);
    if (box.get('users') == null) {
      await box.put('users', [
        {'username': 'admin', 'password': '123456789'}
      ]);
    }
  }

  static Future<bool> validateUser(String username, String password) async {
    var box = Hive.box(authBoxName);
    List users = box.get('users', defaultValue: []);
    for (var user in users) {
      if (user['username'] == username && user['password'] == password) {
        return true;
      }
    }
    return false;
  }
}


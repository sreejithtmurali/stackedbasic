import 'package:shared_preferences/shared_preferences.dart';
import '../models/User.dart';

class UserService {
  static const String _userKey = 'user_data';

  /// Saves the user data to SharedPreferences
  Future<void> saveUser(User user) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_userKey, userToJson(user));
  }

  /// Retrieves the saved user data from SharedPreferences
  Future<User?> getUser() async {
    final preferences = await SharedPreferences.getInstance();
    final userString = preferences.getString(_userKey);
    if (userString != null) {
      try {
        return userFromJson(userString);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Retrieves the access key from the saved user data
  Future<String?> getAccessKey() async {
    final user = await getUser();
    return user?.access;
  }

  /// Clears the saved user data (logout)
  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_userKey);
  }
}

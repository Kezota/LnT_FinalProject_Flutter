import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:lnt_finalproject_flutter/models/app_user.dart';

class AuthStorage {
  static const _usersKey = 'registered_users';
  static const _currentUserKey = 'current_user_email';

  static Future<SharedPreferences> get _prefs async =>
      SharedPreferences.getInstance();

  static Future<List<AppUser>> _users() async {
    final prefs = await _prefs;
    final raw = prefs.getStringList(_usersKey) ?? <String>[];
    return raw
        .map(
          (item) => AppUser.fromMap(jsonDecode(item) as Map<String, dynamic>),
        )
        .toList();
  }

  static Future<void> _saveUsers(List<AppUser> users) async {
    final prefs = await _prefs;
    await prefs.setStringList(
      _usersKey,
      users.map((user) => jsonEncode(user.toMap())).toList(),
    );
  }

  static Future<void> register(AppUser user) async {
    final users = await _users();
    final existingIndex = users.indexWhere(
      (value) => value.email.toLowerCase() == user.email.toLowerCase(),
    );
    if (existingIndex >= 0) {
      throw Exception('Email sudah terdaftar.');
    }

    users.add(user);
    await _saveUsers(users);
  }

  static Future<AppUser?> findUserByEmail(String email) async {
    final users = await _users();
    for (final user in users) {
      if (user.email.toLowerCase() == email.toLowerCase()) {
        return user;
      }
    }
    return null;
  }

  static Future<AppUser?> login(String email, String password) async {
    final user = await findUserByEmail(email);
    if (user == null || user.password != password) {
      return null;
    }

    final prefs = await _prefs;
    await prefs.setString(_currentUserKey, user.email);
    return user;
  }

  static Future<void> logout() async {
    final prefs = await _prefs;
    await prefs.remove(_currentUserKey);
  }

  static Future<String?> currentUserEmail() async {
    final prefs = await _prefs;
    return prefs.getString(_currentUserKey);
  }
}

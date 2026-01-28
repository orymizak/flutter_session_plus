/// Copyright (c) 2020, Jhourlad Estrella.
/// All rights reserved. Use of this source code is governed by a
/// MIT-style license that can be found in the LICENSE.md file.
/// flutter_session file package.
///
/// Adds session-like functionality to Flutter
library flutter_session_custom;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// flutter_session
/// A package that adds session functionality to Flutter
class FlutterSession {
  /// Initialize session container
  final Map<String, dynamic> _session = {};

  // Yes, it uses SharedPreferences
  SharedPreferences? prefs;

  // Initialize the SharedPreferences instance
  Future<void> _initSharedPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  /// Session cleaner
  ///
  /// @returns Future<void>
  Future<void> clear() async {
    await _initSharedPrefs();
    await prefs?.clear();
  }

  /// Item getter
  ///
  /// @param key String
  /// @returns Future<dynamic>
  Future<dynamic> get(String key) async {
    await _initSharedPrefs();
    try {
      final value = prefs?.get(key);
      if (value == null) return null;
      return json.decode(value as String);
    } catch (e) {
      return prefs?.get(key);
    }
  }

  /// Item setter
  ///
  /// @param key String
  /// @param value dynamic
  /// @returns Future<void>
  Future<void> set(String key, dynamic value) async {
    await _initSharedPrefs();

    // Detect item type
    switch (value.runtimeType) {
      // String
      case String:
        {
          await prefs?.setString(key, value);
        }
        break;

      // Integer
      case int:
        {
          await prefs?.setInt(key, value);
        }
        break;

      // Boolean
      case bool:
        {
          await prefs?.setBool(key, value);
        }
        break;

      // Double
      case double:
        {
          await prefs?.setDouble(key, value);
        }
        break;

      // List<String>
      case List:
        {
          await prefs?.setStringList(key, value);
        }
        break;

      // Object
      default:
        {
          await prefs?.setString(key, jsonEncode(value.toJson()));
        }
    }

    // Add item to session container
    _session.putIfAbsent(key, () => value);
  }
}
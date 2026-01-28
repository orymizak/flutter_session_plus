/// Copyright (c) 2020-2026, Jhourlad Estrella & Juan Batiz.
/// All rights reserved. Use of this source code is governed by a
/// MIT-style license that can be found in the LICENSE.md file.
/// flutter_session_custom file package.
///
/// Adds session-like functionality to Flutter with Sound Null Safety.
library flutter_session_custom;

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// FlutterSession
/// A modernized package that adds session functionality to Flutter.
/// Now features a Singleton pattern to prevent redundant I/O operations.
class FlutterSession {
  // Private constructor for Singleton pattern
  FlutterSession._internal();

  // The single instance of FlutterSession
  static final FlutterSession _instance = FlutterSession._internal();

  // Factory constructor to return the same instance every time
  factory FlutterSession() => _instance;

  // Internal cache for SharedPreferences
  SharedPreferences? _prefs;

  /// Lazy initializer for SharedPreferences.
  /// This ensures the instance is only created once and reused.
  Future<SharedPreferences> get _instancePrefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// Session cleaner
  /// Removes all data stored in the underlying SharedPreferences.
  /// 
  /// @returns Future<void>
  Future<void> clear() async {
    final p = await _instancePrefs;
    await p.clear();
  }

  /// Item getter
  /// Retrieves a value from the session and attempts to decode it from JSON.
  ///
  /// @param key String
  /// @returns Future<dynamic> - The decoded object, or null if key is not found.
  Future<dynamic> get(String key) async {
    final p = await _instancePrefs;
    try {
      final String? value = p.getString(key);
      if (value == null) return null;
      
      return json.decode(value);
    } catch (e) {
      // Fallback: If decoding fails, attempt to return the raw value
      // from legacy SharedPreferences storage.
      return p.get(key);
    }
  }

  /// Item setter
  /// Saves a value to the session. Supports primitive types, Lists,
  /// and Objects that implement the `toJson()` method.
  ///
  /// @param key String
  /// @param value dynamic
  /// @returns Future<void>
  Future<void> set(String key, dynamic value) async {
    final p = await _instancePrefs;

    // Detect item type using 'is' for better Type Promotion in Dart 3
    if (value is String || value is int || value is bool || value is double) {
      // We encode primitives to JSON to maintain consistency with the 'get' method
      await p.setString(key, jsonEncode(value));
    } 
    else if (value is List<String>) {
      // Direct support for String Lists
      await p.setStringList(key, value);
    } 
    else {
      // For Custom Objects: ensure they have a toJson() method.
      // We use a try-catch to provide clear feedback if the method is missing.
      try {
        await p.setString(key, jsonEncode(value.toJson()));
      } catch (e) {
        throw Exception(
          "FlutterSession Error: The object for key '$key' must implement toJson()."
        );
      }
    }
  }
}
/// Copyright (c) 2020-2026, Jhourlad Estrella & Juan Batiz.
/// All rights reserved. Use of this source code is governed by a
/// MIT-style license that can be found in the LICENSE file.
/// flutter_session_custom file package.
///
/// Adds session-like functionality to Flutter with Sound Null Safety.
library;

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
    return _prefs ??= await SharedPreferences.getInstance();
  }

  /// Session cleaner
  /// Removes all data stored in the underlying SharedPreferences.
  ///
  /// @returns `Future<void>`
  Future<void> clear() async {
    final p = await _instancePrefs;
    await p.clear();
  }

  /// Removes a single key from the session.
  ///
  /// @param key String
  /// @returns `Future<bool>` - true if the operation succeeded.
  Future<bool> remove(String key) async {
    final p = await _instancePrefs;
    return p.remove(key);
  }

  /// Item getter
  /// Retrieves a value from the session and attempts to decode it from JSON.
  ///
  /// @param key String
  /// @returns `Future<dynamic>` - The decoded object, or null if key is not found.
  Future<dynamic> get(String key) async {
    final p = await _instancePrefs;
    final Object? raw = p.get(key);
    if (raw is! String) {
      // null, List<String> (stored natively) or legacy non-string values.
      return raw;
    }
    try {
      return json.decode(raw);
    } on FormatException {
      // Legacy plain (non-JSON) string stored by older versions.
      return raw;
    }
  }

  /// Item setter
  /// Saves a value to the session. Supports primitive types, Lists, Maps
  /// and Objects that implement the `toJson()` method.
  ///
  /// Passing `null` removes the key.
  ///
  /// @param key String
  /// @param value dynamic
  /// @returns `Future<void>`
  Future<void> set(String key, dynamic value) async {
    final p = await _instancePrefs;

    if (value == null) {
      await p.remove(key);
    } else if (value is List<String>) {
      // Direct support for String Lists
      await p.setStringList(key, value);
    } else if (value is String ||
        value is num ||
        value is bool ||
        value is List ||
        value is Map) {
      // Encoded to JSON to keep consistency with the 'get' method.
      // Nested custom objects are handled by jsonEncode via toJson().
      await p.setString(key, _encode(key, value));
    } else {
      // For Custom Objects: ensure they have a toJson() method.
      final dynamic encodable;
      try {
        encodable = value.toJson();
      } on NoSuchMethodError {
        throw ArgumentError.value(
          value,
          'value',
          "FlutterSession Error: The object for key '$key' must implement toJson().",
        );
      }
      await p.setString(key, _encode(key, encodable));
    }
  }

  String _encode(String key, Object? value) {
    try {
      return jsonEncode(value);
    } on JsonUnsupportedObjectError catch (e) {
      throw ArgumentError.value(
        value,
        'value',
        "FlutterSession Error: The value for key '$key' is not JSON-encodable "
            '(${e.unsupportedObject.runtimeType}).',
      );
    }
  }
}

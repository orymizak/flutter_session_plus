## [1.1.0] - 2026-11-26
* Renamed package from `flutter_session_custom` to `flutter_session_plus`
  (library: `package:flutter_session_plus/flutter_session_plus.dart`). API unchanged.

## [1.0.1] - 2026-11-26
* Dependencies: `shared_preferences` `>=2.2.0 <3.0.0` (resolves to 2.5.x on current SDKs; drops discontinued `shared_preferences_ios`/`_macos`)
* Removed unused and discontinued `js` dependency
* Declared `flutter` SDK dependency; supports any Dart 3 SDK (`>=3.0.0`, Flutter `>=3.10.0`)
* Dev: replaced `lints`/`test` with `flutter_lints` ^6.0.0 and `flutter_test`; added `analysis_options.yaml`
* `set()` now JSON-encodes `List` and `Map` values directly and removes the key when `value` is `null`
* `set()` throws `ArgumentError` (instead of a generic `Exception`) and no longer masks errors thrown inside `toJson()`
* `get()` no longer relies on exceptions to read `List<String>` or legacy values
* Added `remove(key)` and unit tests

## [1.0.0]
* Singleton refactor and Dart 3 migration

## [0.2.0] - 2026-01-28
* Migrated to Dart null safety
* Updated SDK constraint to support Dart 2.12+
* Added proper type annotations to all methods and fields
* Improved null-safety checks in get() method
* Removed unnecessary `this` references

## [0.1.1] - 2020-07-27
* Updated example

## [0.1.0] - 2020-07-27
* Add object support

## [0.0.7] - 2020-07-22
* Moved Concession to FlutterSession


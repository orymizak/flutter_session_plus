# flutter_session_plus

A refactored and modernized version of the legacy **flutter_session** package, optimized for **Dart 3.x** and **Sound Null Safety**.

This package provides a lightweight abstraction over `shared_preferences` for session-like persistence across **mobile**, **web**, and **desktop** platforms.

Legacy-focused package  
This package is intended primarily for maintaining or migrating legacy projects
that previously depended on `flutter_session`.
For new projects, consider more modern state management or secure storage solutions.

---

## Intended Use

This package is designed for:
- Maintaining existing projects that rely on `flutter_session`
- Migrating legacy codebases to Dart 3 and Sound Null Safety
- Simple session-like persistence without additional abstractions

It is not intended to be a full session manager, authentication solution,
or a replacement for secure storage libraries.

---

## Technical Enhancements

### Singleton Implementation
Replaced standard constructors with a factory pattern to guarantee a single
instance of `SharedPreferences`, preventing redundant I/O overhead.

### Type Safety
Migrated from `runtimeType` switch blocks to the `is` operator, enabling
Dart type promotion and avoiding issues with obfuscated code.

### Serialization Strategy
All stored primitives and custom objects are JSON-encoded strings.
This ensures predictable decoding with graceful fallback for legacy
or non-JSON values.

String lists are stored natively using SharedPreferences for efficiency.

---

## Installation

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_session_plus: ^1.1.0
```

### Migrating from `flutter_session`
Replace the dependency and the import; the API is unchanged:

```dart
import 'package:flutter_session_plus/flutter_session_plus.dart';
```

> Previously published as `flutter_session_custom` (now discontinued). Same API: just rename the dependency and the import.

---

## API Reference

### Accessing the Instance
The class uses lazy initialization for the internal `SharedPreferences` instance.

```dart
final session = FlutterSession();
```

---

### Persistence Methods

#### Write (set)
Supports:
- String
- int
- double
- bool
- List<String>
- List / Map of JSON-encodable values
- Any object implementing toJson()

Passing `null` removes the key. Non-encodable values throw `ArgumentError`.

```dart
await FlutterSession().set("key", value);
```

---

#### Remove a key

```dart
await FlutterSession().remove("key");
```

---

#### Read (get)
Returns a Future<dynamic>.

Attempts to decode stored JSON strings back into their original types.
Returns null if the key does not exist.

```dart
dynamic data = await FlutterSession().get("key");
```

---

#### Clear Session
Invokes the underlying clear() method from shared_preferences
to wipe all stored session data.

```dart
await FlutterSession().clear();
```

---

## Custom Object Requirements

Any class stored via set() must implement a
Map<String, dynamic> toJson() method to comply with jsonEncode.

```dart
class UserModel {
  final int id;
  final String email;

  UserModel({required this.id, required this.email});

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
  };
}
```

---

## Internal Architecture

Internally, the package promotes all non-list values to JSON strings.

This design prevents TypeMismatchException when reading values that may
be stored differently across platforms (for example, int vs double
on Web versus Mobile).

---

## Limitations

- No session expiration or TTL support
- Stored values persist until explicitly cleared
- Data is not encrypted; sensitive information should be handled externally

---

## Platform Notes

- On Web, data is backed by browser storage via shared_preferences
- Behavior may vary depending on browser storage policies

---

## Usage Example

```dart
// Direct usage
await FlutterSession().set("token", myJWTToken);

// Or via instance
final session = FlutterSession();
await session.set("name", "jhourlad");
await session.set("id", 1);
await session.set("price", 10.50);
await session.set("isOK", true);
```

# flutter_session_custom

A modernized, high-performance version of the legacy `flutter_session`, now fully compatible with **Dart 3** and **Sound Null Safety**.

Adds easy session management to Flutter. Works seamlessly across mobile, web, and desktop builds.

## Key Features
- **Sound Null Safety**: Rewritten for Dart 3.x.
- **Singleton Pattern**: Efficient memory usage and single initialization.
- **Type-Safe Storage**: Consistent data handling using JSON serialization.
- **Broad Support**: Works with Primitives, Lists, and Custom Objects.

## Usage

### Write values to the session:
The package uses a Singleton pattern, so you can call it directly or store it in a variable.

```dart
// Direct call
await FlutterSession().set("token", myJWTToken);

// Or via instance
var session = FlutterSession();
await session.set("name", "jhourlad");
await session.set("id", 1);
await session.set("price", 10.50);
await session.set("isOK", true);
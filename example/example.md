# Example

```dart
import 'package:flutter_session_custom/flutter_session_custom.dart';

class UserModel {
  UserModel({required this.id, required this.email});
  final int id;
  final String email;
  Map<String, dynamic> toJson() => {'id': id, 'email': email};
}

Future<void> main() async {
  final session = FlutterSession();

  await session.set('token', 'eyJhbGciOi...');
  await session.set('id', 1);
  await session.set('price', 10.50);
  await session.set('isOK', true);
  await session.set('tags', <String>['a', 'b']);
  await session.set('user', UserModel(id: 1, email: 'a@b.c'));

  final String? token = await session.get('token');
  final Map<String, dynamic>? user = await session.get('user');
  print('$token $user');

  await session.remove('token');
  await session.clear();
}
```

## Migrating from `flutter_session`

```yaml
dependencies:
  flutter_session_custom: ^1.0.1
```

```dart
// before
import 'package:flutter_session/flutter_session.dart';
// after
import 'package:flutter_session_custom/flutter_session_custom.dart';
```

The `FlutterSession().get/set/clear` API is unchanged.

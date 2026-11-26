import 'package:flutter_session_custom/flutter_session_custom.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _User {
  _User(this.id, this.email);
  final int id;
  final String email;
  Map<String, dynamic> toJson() => {'id': id, 'email': email};
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    SharedPreferences.setMockInitialValues({
      'legacyInt': 7,
      'legacyPlain': 'not json',
    });
  });

  final session = FlutterSession();

  test('is a singleton', () {
    expect(identical(FlutterSession(), session), isTrue);
  });

  test('reads legacy non-JSON values', () async {
    expect(await session.get('legacyInt'), 7);
    expect(await session.get('legacyPlain'), 'not json');
  });

  test('round-trips primitives', () async {
    await session.set('s', 'hello');
    await session.set('i', 1);
    await session.set('d', 10.5);
    await session.set('b', true);
    expect(await session.get('s'), 'hello');
    expect(await session.get('i'), 1);
    expect(await session.get('d'), 10.5);
    expect(await session.get('b'), true);
  });

  test('round-trips collections', () async {
    await session.set('ls', <String>['a', 'b']);
    await session.set('li', [1, 2, 3]);
    await session.set('m', {'k': 'v', 'n': 1});
    expect(await session.get('ls'), ['a', 'b']);
    expect(await session.get('li'), [1, 2, 3]);
    expect(await session.get('m'), {'k': 'v', 'n': 1});
  });

  test('stores objects with toJson()', () async {
    await session.set('user', _User(1, 'a@b.c'));
    expect(await session.get('user'), {'id': 1, 'email': 'a@b.c'});
  });

  test('throws ArgumentError for objects without toJson()', () async {
    expect(() => session.set('bad', Object()), throwsArgumentError);
  });

  test('null removes the key, missing key returns null', () async {
    await session.set('tmp', 'x');
    await session.set('tmp', null);
    expect(await session.get('tmp'), isNull);
    expect(await session.get('missing'), isNull);
  });

  test('remove and clear', () async {
    await session.set('r', 1);
    expect(await session.remove('r'), isTrue);
    expect(await session.get('r'), isNull);
    await session.clear();
    expect(await session.get('s'), isNull);
  });
}

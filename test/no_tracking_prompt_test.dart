import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the package does not depend on advertising_id', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();

    expect(pubspec, isNot(contains('advertising_id')));
  });

  test('no library file imports advertising_id', () {
    final offenders = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where((f) => f.readAsStringSync().contains('advertising_id'))
        .map((f) => f.path)
        .toList();

    expect(offenders, isEmpty);
  });
}

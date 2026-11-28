import 'dart:io';

import 'package:cherry/data/catalog.dart';
import 'package:cherry/data/repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Copied media, posts, approval and likes survive reopening; reset restores seed data', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final dir = await Directory.systemTemp.createTemp('cherry-test');
    addTearDown(() => dir.delete(recursive: true));
    CherryRepository open() =>
        CherryRepository(prefs, Directory('${dir.path}/media'))..load();
    final repo = open();
    await expectLater(
      repo.approve('Noor', adult: false, eligible: true),
      throwsArgumentError,
    );
    await repo.approve(' Noor ', adult: true, eligible: true);
    final original = await File('${dir.path}/photo').writeAsBytes([1, 2, 3]);
    await repo.publish(' A caption ', original.path, gallery: true);
    await original.delete();
    await Future.wait([
      repo.toggleLike('tea'),
      repo.toggleLike('garden'),
      repo.toggleLike('tea'),
    ]);
    final restored = open();
    expect(restored.name, 'Noor');
    expect(restored.posts.first.caption, 'A caption');
    expect(await restored.file(restored.posts.first.image).readAsBytes(), [
      1,
      2,
      3,
    ]);
    expect(restored.posts.singleWhere((p) => p.id == 'garden').likes, 13);
    expect(restored.posts.singleWhere((p) => p.id == 'tea').liked, isFalse);
    await expectLater(
      restored.publish('Missing image', original.path, gallery: true),
      throwsA(isA<FileSystemException>()),
    );
    expect(open().posts.length, 4);
    await restored.signOut();
    expect(open().name, isNull);
    expect(open().posts.length, 4);
    await restored.reset();
    final clean = open();
    expect(clean.name, isNull);
    expect(clean.posts.length, seedPosts.length);
    expect(clean.posts.first.liked, isFalse);
    expect(await clean.media.exists(), isFalse);
  });
}

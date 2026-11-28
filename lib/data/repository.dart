import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'catalog.dart';
import 'models.dart';

class CherryRepository extends ChangeNotifier {
  CherryRepository(this.preferences, this.media);
  final SharedPreferences preferences;
  final Directory media;
  static const key = 'cherry.demo.v1';
  List<Post> _posts = seedPosts;
  List<Post> get posts => _posts;
  String? _name, _userId;
  String? get name => _name;
  Future<void> _pending = Future.value();

  void load() {
    final raw = preferences.getString(key);
    if (raw == null) return;
    final state = jsonDecode(raw) as Map<String, dynamic>;
    _name = state['name'];
    _userId = state['userId'];
    _posts = List.unmodifiable(
      (state['posts'] as List).map((j) => Post.fromJson(j)),
    );
  }

  Future<void> _queue(Future<void> Function() work) {
    final next = _pending.then((_) => work());
    _pending = next.catchError((Object _) {});
    return next;
  }

  Future<void> _save(String? name, String? id, List<Post> posts) async {
    final saved = await preferences.setString(
      key,
      jsonEncode({
        'name': name,
        'userId': id,
        'posts': posts.map((p) => p.toJson()).toList(),
      }),
    );
    if (!saved) throw StateError('Local save failed');
    _name = name;
    _userId = id;
    _posts = List.unmodifiable(posts);
    notifyListeners();
  }

  Future<void> approve(
    String alias, {
    required bool adult,
    required bool eligible,
  }) => _queue(() async {
    if (alias.trim().isEmpty || !adult || !eligible) {
      throw ArgumentError('Incomplete demo eligibility');
    }
    await _save(
      alias.trim(),
      DateTime.now().microsecondsSinceEpoch.toString(),
      _posts,
    );
  });
  Future<void> signOut() => _queue(() => _save(null, null, _posts));
  Future<void> reset() => _queue(() async {
    await _save(null, null, seedPosts);
    if (await media.exists()) await media.delete(recursive: true);
  });
  File file(String filename) =>
      File('${media.path}/${filename.split('/').last}');
  Future<void> toggleLike(String id) => _queue(() async {
    if (_name == null) throw StateError('Sign in first');
    await _save(_name, _userId, [
      for (final post in _posts) post.id == id ? post.toggle() : post,
    ]);
  });
  Future<void> publish(
    String caption,
    String source, {
    required bool gallery,
  }) => _queue(() async {
    if (_name == null ||
        caption.trim().isEmpty ||
        (!gallery && !samples.any((s) => s.image == source))) {
      throw ArgumentError('A session, caption and image are required');
    }
    final now = DateTime.now().toUtc();
    final id = now.microsecondsSinceEpoch.toString();
    final image = gallery ? 'post-$id' : source;
    try {
      if (gallery) {
        await media.create(recursive: true);
        await File(source).copy(file(image).path);
      }
      final post = Post(
        id,
        _name!,
        caption.trim(),
        image,
        0,
        authorId: _userId,
        createdAt: now.toIso8601String(),
      );
      await _save(_name, _userId, [post, ..._posts]);
    } catch (_) {
      if (gallery && await file(image).exists()) await file(image).delete();
      rethrow;
    }
  });
}

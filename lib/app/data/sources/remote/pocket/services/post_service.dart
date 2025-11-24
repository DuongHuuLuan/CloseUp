import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:locket_clone/app/core/helpers/image_url_helper.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/service.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:pocketbase/pocketbase.dart';

class PocketPostService extends PocketService {
  PocketPostService(super.pb);

  Future<RecordModel?> getPost(String id) async {
    try {
      final record = await pb.collection(posts).getOne(id);
      final imageUrl = await getPocketbaseImageUrl(
        pb,
        record,
        'image',
        withToken: true,
      );
      record.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);
      return record;
    } catch (_) {}
    return null;
  }

  Future<List<RecordModel>?> getPosts() async {
    try {
      final records = await pb.collection(posts).getFullList();
      for (final record in records) {
        final imageUrl = await getPocketbaseImageUrl(
          pb,
          record,
          'image',
          withToken: true,
        );
        record.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);
      }
      return records;
    } catch (_) {}
    return null;
  }

  Future<Post> createPost(Map<String, dynamic> body, File? file) async {
    try {
      final List<http.MultipartFile> files = [];

      if (file != null) {
        final stream = http.ByteStream(file.openRead());
        final length = await file.length();
        files.add(
          http.MultipartFile(
            'image',
            stream,
            length,
            filename: file.path.split('/').last,
          ),
        );
      }

      final record = await pb
          .collection(posts)
          .create(body: body, files: files);
      final imageUrl = await getPocketbaseImageUrl(
        pb,
        record,
        'image',
        withToken: true,
      );
      record.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);

      return Post.fromRecordModel(record);
    } catch (e) {
      rethrow;
    }
  }

  Future<Post> updatePost(
    String id,
    Map<String, dynamic> body, [
    File? file,
  ]) async {
    try {
      final List<http.MultipartFile> files = [];

      if (file != null) {
        final stream = http.ByteStream(file.openRead());
        final length = await file.length();
        files.add(
          http.MultipartFile(
            'image',
            stream,
            length,
            filename: file.path.split('/').last,
          ),
        );
      }

      final record = await pb
          .collection(posts)
          .update(id, body: body, files: files);

      final imageUrl = await getPocketbaseImageUrl(
        pb,
        record,
        'image',
        withToken: true,
      );
      record.set('imageUrl', imageUrl.isNotEmpty ? imageUrl : null);

      return Post.fromRecordModel(record);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteMyPost(String postId) async {
    try {
      await pb.collection(posts).delete(postId);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteShare(String shareId) async {
    try {
      await pb.collection('shares').delete(shareId);
    } catch (e) {
      rethrow;
    }
  }
}

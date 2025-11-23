import 'dart:io';

import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';

class EditViewModel extends ChangeNotifier {
  PostRepository postRepo;

  EditViewModel(this.postRepo);

  Future<void> createPost(
    String? caption,
    File? file,
    List<Profile> profiles,
  ) async {
    await postRepo.createPost(caption, file, profiles);
  }
}

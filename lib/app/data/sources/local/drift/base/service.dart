import 'package:flutter/widgets.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class DriftService {
  @protected
  final DriftBase db;

  DriftService(this.db)
    : profiles = db.profiles,
      relations = db.relations,
      posts = db.posts,
      shares = db.shares,
      messages = db.messages;

  final $ProfilesTable profiles;
  final $RelationsTable relations;
  final $PostsTable posts;
  final $SharesTable shares;
  final $MessagesTable messages;
}

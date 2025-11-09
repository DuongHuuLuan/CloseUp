import 'dart:async';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/converters.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/conversation_service.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/repositories/conversation_repo.dart';
import 'package:locket_clone/app/domain/models/relation.dart';

class ConversationRepoImpl implements ConversationRepository {
  final LocalConversationService _localService;

  final String _currentUserId;

  ConversationRepoImpl(DriftBase drift, this._currentUserId)
    : _localService = LocalConversationService(drift);

  @override
  Stream<List<({Profile user, Message? message})>> watchConversations() {
    final status = RelationStatus.accepted.toInt();
    return _localService
        .watchConversationsOf(_currentUserId, status)
        .map(
          (rows) => rows
              .map(
                (row) => (
                  user: row.profile.toDomain(),
                  message: row.message?.toDomain(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<({Profile user, Message? message})>> getConversations() async {
    return watchConversations().first;
  }

  @override
  void dispose() {}
}

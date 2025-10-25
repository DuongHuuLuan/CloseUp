import 'dart:async';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/converters.dart';
import 'package:locket_clone/app/data/sources/local/services/mappers.dart';
import 'package:locket_clone/app/data/sources/local/services/conversation_service.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/repositories/conversation_repo.dart';
import 'package:locket_clone/app/domain/models/friend.dart';

class ConversationRepoImpl implements ConversationRepository {
  final DriftConversationService _localService;

  final String _currentUserId;

  ConversationRepoImpl(DriftBase drift, this._currentUserId)
    : _localService = DriftConversationService(drift);

  @override
  Stream<List<({User user, Message? message})>> watchConversations() {
    final status = friendStatus.toSql(FriendStatus.accepted);
    return _localService
        .watchConversationsOf(_currentUserId, status)
        .map(
          (rows) => rows
              .map(
                (row) => (
                  user: row.user.toDomain(),
                  message: row.message?.toDomain(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<({User user, Message? message})>> getConversations() async {
    return watchConversations().first;
  }

  @override
  void dispose() {}
}

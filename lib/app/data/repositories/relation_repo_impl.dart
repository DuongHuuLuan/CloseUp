import 'dart:async';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/remote/pocket/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';
import 'package:locket_clone/app/data/sources/source.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';

class RelationRepoImpl implements RelationRepository {
  final LocalDataSource _local;
  final RemoteDataSource _remote;

  RelationRepoImpl(DataSource source)
    : _local = source.local,
      _remote = source.remote;

  String? get _userId => _remote.userId;

  @override
  Stream<List<RelationItem>> watchRelations() {
    if (_userId == null) return Stream.value([]);

    return _local.relationService
        .watchRelations(_userId!)
        .map(
          (rows) => rows
              .map(
                (r) => (
                  relation: r.relation.toRelationModel(),
                  profile: r.user.toProfileModel(),
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<RelationItem>> getRelations() {
    return watchRelations().first;
  }

  @override
  Future<void> sendFriendRequest(String partnerId) {
    if (_userId == null) return Future.value();
    final aUserId = _userId!.compareTo(partnerId) < 0 ? _userId : partnerId;
    final bUserId = _userId!.compareTo(partnerId) < 0 ? partnerId : _userId;

    final status = (_userId == aUserId)
        ? RelationStatus.aRequest
        : RelationStatus.bRequest;

    final relation = Relation(
      id: '',
      aUserId: aUserId!,
      bUserId: bUserId!,
      status: status,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return _remote.relationService.createRelation(relation.toJson());
  }

  @override
  Future<void> removeFriend(String relationId) {
    return _remote.relationService.deleteRelation(relationId);
  }

  @override
  Future<void> respondToRequest(Relation relation, bool accept) {
    if (accept) {
      final relationUpdate = relation.copyWith(status: RelationStatus.accepted);

      return _remote.relationService.updateRelation(
        relation.id,
        relationUpdate.toJson(),
      );
    } else {
      return _remote.relationService.deleteRelation(relation.id);
    }
  }

  @override
  Future<void> cancelRequest(String relationId) {
    return _remote.relationService.deleteRelation(relationId);
  }

  @override
  Future<void> blockFriend(Relation relation) {
    if (_userId == null) return Future.value();

    final status = (_userId == relation.aUserId)
        ? RelationStatus.aBlock
        : RelationStatus.bBlock;

    final relationUpdate = relation.copyWith(status: status);

    return _remote.relationService.updateRelation(
      relation.id,
      relationUpdate.toJson(),
    );
  }

  @override
  Future<void> blockUser(String partnerId) {
    if (_userId == null) return Future.value();
    final aUserId = _userId!.compareTo(partnerId) < 0 ? _userId : partnerId;
    final bUserId = _userId!.compareTo(partnerId) < 0 ? partnerId : _userId;

    final status = (_userId == aUserId)
        ? RelationStatus.aBlock
        : RelationStatus.bBlock;

    final relation = Relation(
      id: '',
      aUserId: aUserId!,
      bUserId: bUserId!,
      status: status,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return _remote.relationService.createRelation(relation.toJson());
  }

  @override
  Future<void> unblockUser(String relationId) {
    if (_userId == null) return Future.value();
    return _remote.relationService.deleteRelation(relationId);
  }
}

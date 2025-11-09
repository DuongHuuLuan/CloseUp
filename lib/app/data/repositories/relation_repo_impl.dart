import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/mappers.dart';
import 'package:locket_clone/app/data/sources/local/drift/services/relation_service.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';

class RelationRepoImpl implements RelationRepository {
  final DriftRelationService _localService;
  final String _currentUserId;

  RelationRepoImpl(DriftBase drift, this._currentUserId)
    : _localService = DriftRelationService(drift);

  @override
  Stream<List<RelationItem>> watchRelations() {
    final relationStatus = RelationStatus.accepted;
    return _localService
        .watchRelationsOf(_currentUserId, relationStatus.index)
        .map(
          (rows) => rows
              .map(
                (r) => (
                  relation: r.relation.toDomain(),
                  user: r.profile.toDomain(),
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
  Stream<RelationItem?> watchRelationByUser(String partnerId) {
    final relationStatus = RelationStatus.accepted;
    return _localService
        .watchRelationByUser(_currentUserId, partnerId, relationStatus.index)
        .map(
          (data) => data == null
              ? null
              : (
                  relation: data.relation.toDomain(),
                  user: data.profile.toDomain(),
                ),
        );
  }

  @override
  Future<RelationItem?> getRelationByUser(String partnerId) {
    return watchRelationByUser(partnerId).first;
  }

  @override
  Future<bool> addRelation(String relationId) {
    return Future.value(false);
  }

  @override
  Future<bool> removeRelation(String relationId) {
    return Future.value(false);
  }
}

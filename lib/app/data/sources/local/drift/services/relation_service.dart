import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftRelationService extends DriftService {
  DriftRelationService(super.db);

  Future<RelationData?> getById(String id) async {
    logd('DriftRelationService', 'Getting friend by ID: $id');
    try {
      final query = (db.select(
        relations,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      return query;
    } catch (_) {}
    return null;
  }

  Future<void> upsert(RelationsCompanion f) async {
    logd('DriftRelationService', 'Upserting friend: ${f.id.value}');
    try {
      await db.into(relations).insertOnConflictUpdate(f);
    } catch (_) {}
  }

  Future<int> deleteById(String id) {
    logd('DriftRelationService', 'Deleting friend: $id');
    try {
      (db.delete(relations)..where((t) => t.id.equals(id))).go();
    } catch (_) {}
    return Future.value(0);
  }

  Stream<List<({RelationData relation, ProfileData user})>> watchRelations(
    String currentUserId,
  ) {
    logd('DriftRelationService', 'Watching friends of: $currentUserId');
    try {
      final q =
          (db.select(relations)..where(
                (f) =>
                    (f.aUserId.equals(currentUserId) |
                    f.bUserId.equals(currentUserId)),
              ))
              .join([
                innerJoin(
                  profiles,
                  (profiles.id.equalsExp(relations.aUserId) |
                          profiles.id.equalsExp(relations.bUserId)) &
                      profiles.id.equals(currentUserId).not(),
                ),
              ])
            ..orderBy([OrderingTerm.asc(relations.createdAt)]);

      return q.watch().map((rows) {
        return rows.map((r) {
          final relation = r.readTable(relations);
          final user = r.readTable(profiles);
          return (relation: relation, user: user);
        }).toList();
      });
    } catch (_) {}
    return Stream.value([]);
  }

  Future<List<String>> getIdList() async {
    logd('DriftRelationService', 'Getting friend IDs');
    try {
      final query = db.select(relations).map((row) => row.id);
      return query.get();
    } catch (_) {}
    return [];
  }
}

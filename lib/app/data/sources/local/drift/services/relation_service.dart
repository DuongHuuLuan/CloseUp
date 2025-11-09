import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class LocalRelationService {
  final DriftBase db;
  final $RelationsTable relations;
  final $ProfilesTable profiles;

  LocalRelationService(this.db) : relations = db.relations, profiles = db.profiles;

  Future<void> upsertRelation(RelationsCompanion f) async {
    await db.into(relations).insert(f, mode: InsertMode.insertOrReplace);
  }

  Future<int> removeById(String id) =>
      (db.delete(relations)..where((t) => t.id.equals(id))).go();

  Stream<List<({RelationData relation, ProfileData profile})>> watchRelationsOf(
    String currentUserId,
    int relationStatus,
  ) {
    final q =
        (db.select(relations)..where(
              (f) =>
                  (f.aUserId.equals(currentUserId) |
                      f.bUserId.equals(currentUserId)) &
                  f.status.equals(relationStatus),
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
        final profile = r.readTable(profiles);
        return (relation: relation, profile: profile);
      }).toList();
    });
  }

  Stream<({RelationData relation, ProfileData profile})?> watchRelationByUser(
    String currentUserId,
    String partnerId,
    int relationStatus,
  ) {
    final q =
        (db.select(relations)..where(
              (f) =>
                  (((f.aUserId.equals(currentUserId) &
                          f.bUserId.equals(partnerId)) |
                      (f.bUserId.equals(currentUserId) &
                          f.aUserId.equals(partnerId)))) &
                  f.status.equals(relationStatus),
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

    return q.watchSingleOrNull().map((data) {
      if (data == null) return null;
      final relation = data.readTable(relations);
      final profile = data.readTable(profiles);
      return (relation: relation, profile: profile);
    });
  }
}

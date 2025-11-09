import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/profile.dart';

typedef RelationItem = ({Relation relation, Profile user});

abstract class RelationRepository {
  Stream<List<RelationItem>> watchRelations();
  Future<List<RelationItem>> getRelations();
  Stream<RelationItem?> watchRelationByUser(String partnerId);
  Future<RelationItem?> getRelationByUser(String partnerId);
  Future<bool> addRelation(String relationId);
  Future<bool> removeRelation(String relationId);
}

enum RelationStatus { pending, accepted, blocked }

class Relation {
  final String id;
  final String aUserId;
  final String bUserId;
  final RelationStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Relation({
    required this.id,
    required this.aUserId,
    required this.bUserId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
}

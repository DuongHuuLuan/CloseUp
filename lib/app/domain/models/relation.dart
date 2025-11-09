class RelationStatus {
  static const String aRequest = 'aRequest';
  static const String bRequest = 'bRequest';
  static const String accepted = 'accepted';
  static const String aBlock = 'aBlock';
  static const String bBlock = 'bBlock';
}

class Relation {
  final String id;
  final String aUserId;
  final String bUserId;
  final String status;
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

  Relation copyWith({
    String? id,
    String? aUserId,
    String? bUserId,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Relation(
      id: id ?? this.id,
      aUserId: aUserId ?? this.aUserId,
      bUserId: bUserId ?? this.bUserId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';

class LocalMessageService {
  final DriftBase db;
  final $MessagesTable messages;
  final $SharesTable shares;
  final $PostsTable posts;
  final $ProfilesTable profiles;

  LocalMessageService(this.db)
    : messages = db.messages,
      shares = db.shares,
      posts = db.posts,
      profiles = db.profiles;

  Stream<List<({MessageData message, PostData? post})>> watchMessages(
    String aUser,
    String bUser,
  ) {
    final q =
        (db.select(messages)
              ..where(
                (t) =>
                    (t.senderId.equals(aUser) & t.receiverId.equals(bUser)) |
                    (t.senderId.equals(bUser) & t.receiverId.equals(aUser)),
              )
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .join([
              leftOuterJoin(
                shares,
                (shares.receiverId.equals(aUser) |
                        shares.receiverId.equals(bUser)) &
                    shares.id.equalsExp(messages.shareId),
              ),
              leftOuterJoin(
                posts,
                (posts.posterId.equals(aUser) | posts.posterId.equals(bUser)) &
                    posts.id.equalsExp(shares.postId),
              ),
            ]);
    return (q.map((row) {
      final message = row.readTable(messages);
      final post = row.readTableOrNull(posts);
      return (message: message, post: post);
    }).watch());
  }

  Future<void> insertMessage(MessagesCompanion data) async {
    await db.into(messages).insert(data);
  }

  Future<int> setEmoji(
    String profileId,
    String messageId,
    String? emoji,
    int updatedAt,
  ) {
    return (db.update(messages)..where(
          (t) =>
              t.receiverId.equals(profileId) &
              t.senderId.equals(profileId).not() &
              t.id.equals(messageId),
        ))
        .write(
          MessagesCompanion(emoji: Value(emoji), updatedAt: Value(updatedAt)),
        );
  }

  Future<int> deleteById(String profileId, String messageId) {
    return (db.delete(messages)..where(
          (t) =>
              t.senderId.equals(profileId) &
              t.receiverId.equals(profileId).not() &
              t.id.equals(messageId),
        ))
        .go();
  }
}

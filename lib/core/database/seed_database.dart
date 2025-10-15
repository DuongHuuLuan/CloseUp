import 'package:drift/drift.dart';
import 'package:locket_clone/core/database/app_database.dart';
import 'package:locket_clone/features/chat/entities/message.dart';
import 'package:locket_clone/features/friends/models/friend.dart';

Future<void> seedDatabase(AppDatabase db) async {
  final count = await (db.select(db.users)..limit(1)).get();
  if (count.isNotEmpty) return;

  await db.transaction(() async {
    const uTest = 'u0';
    const uTho = 'u1';
    const uDuc = 'u2';
    const uLuan = 'u3';

    await db.batch((b) {
      b.insertAll(db.users, [
        UsersCompanion.insert(
          id: uTest,
          username: 'test.user',
          firstName: 'Test',
          lastName: 'User',
          avatarUrl: const Value(null),
          createdAt: DateTime.now(),
        ),
        UsersCompanion.insert(
          id: uTho,
          username: 'tho.nguyen',
          firstName: 'Thọ',
          lastName: 'Nguyễn',
          avatarUrl: const Value(null),
          createdAt: DateTime.now(),
        ),
        UsersCompanion.insert(
          id: uDuc,
          username: 'duc.le',
          firstName: 'Đức',
          lastName: 'Lê',
          avatarUrl: const Value(null),
          createdAt: DateTime.now(),
        ),
        UsersCompanion.insert(
          id: uLuan,
          username: 'luan.duong',
          firstName: 'Luân',
          lastName: 'Dương',
          avatarUrl: const Value(null),
          createdAt: DateTime.now(),
        ),
      ]);
    });

    const fTho = 'f1';
    const fDuc = 'f2';
    const fLuan = 'f3';

    await db.batch((b) {
      b.insertAll(db.friends, [
        FriendsCompanion.insert(
          id: fTho,
          aUserId: uTest,
          bUserId: uTho,
          status: FriendStatus.accepted,
          createdAt: DateTime.now(),
        ),
        FriendsCompanion.insert(
          id: fDuc,
          aUserId: uTest,
          bUserId: uDuc,
          status: FriendStatus.accepted,
          createdAt: DateTime.now(),
        ),
        FriendsCompanion.insert(
          id: fLuan,
          aUserId: uTest,
          bUserId: uLuan,
          status: FriendStatus.accepted,
          createdAt: DateTime.now(),
        ),
      ]);
    });

    const cTest = 'c0';
    const cTho = 'c1';
    const cDuc = 'c2';
    const cLuan = 'c3';

    await db.batch((b) {
      b.insertAll(db.closeups, [
        CloseupsCompanion.insert(
          id: cTest,
          posterId: uTest,
          imageUrl:
              'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          caption: const Value('All day'),
          createdAt: DateTime.now(),
        ),
        CloseupsCompanion.insert(
          id: cTho,
          posterId: uTho,
          imageUrl:
              'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          caption: const Value('Morning'),
          createdAt: DateTime.now(),
        ),
        CloseupsCompanion.insert(
          id: cDuc,
          posterId: uDuc,
          imageUrl:
              'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          caption: const Value('Afternoon'),
          createdAt: DateTime.now(),
        ),
        CloseupsCompanion.insert(
          id: cLuan,
          posterId: uLuan,
          imageUrl:
              'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
          caption: const Value('Evening'),
          createdAt: DateTime.now(),
        ),
      ]);
    });

    const sTest = 's0';
    const sTho = 's1';
    const sDuc = 's2';
    const sLuan = 's3';

    await db.batch((b) {
      b.insertAll(db.shares, [
        SharesCompanion.insert(
          id: sTest,
          closeupId: cTest,
          receiverId: uDuc,
          emoji: const Value('😍'),
          createdAt: DateTime.now(),
        ),
        SharesCompanion.insert(
          id: sTho,
          closeupId: cTho,
          receiverId: uTest,
          emoji: const Value('🔥'),
          createdAt: DateTime.now(),
        ),
        SharesCompanion.insert(
          id: sDuc,
          closeupId: cDuc,
          receiverId: uTest,
          emoji: const Value('😂'),
          createdAt: DateTime.now(),
        ),
        SharesCompanion.insert(
          id: sLuan,
          closeupId: cLuan,
          receiverId: uTest,
          emoji: const Value('👍'),
          createdAt: DateTime.now(),
        ),
      ]);
    });

    const m1 = 'm1';
    const m2 = 'm2';
    const m3 = 'm3';
    const m4 = 'm4';

    await db.batch((b) {
      b.insertAll(db.messages, [
        MessagesCompanion.insert(
          id: m1,
          senderId: uTest,
          receiverId: uTho,
          content: 'Amazing!',
          replyId: const Value(sTho),
          emoji: const Value('😂'),
          status: MessageStatus.read,
          createdAt: DateTime.now().add(Duration(minutes: -15)),
        ),
        MessagesCompanion.insert(
          id: m2,
          senderId: uTho,
          receiverId: uTest,
          content: 'Yeah!',
          replyId: const Value(null),
          emoji: const Value(null),
          status: MessageStatus.unread,
          createdAt: DateTime.now(),
        ),
        MessagesCompanion.insert(
          id: m3,
          senderId: uDuc,
          receiverId: uTest,
          content: 'This photo is awesome!',
          replyId: const Value(sTest),
          emoji: const Value('😍'),
          status: MessageStatus.read,
          createdAt: DateTime.now().add(Duration(minutes: -20)),
        ),
        MessagesCompanion.insert(
          id: m4,
          senderId: uTest,
          receiverId: uDuc,
          content: 'Thanks bro',
          replyId: const Value(null),
          emoji: const Value(null),
          status: MessageStatus.unread,
          createdAt: DateTime.now().add(Duration(minutes: -5)),
        ),
      ]);
    });
  });
}

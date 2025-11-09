// import 'package:drift/drift.dart';
// import 'package:locket_clone/app/core/database/driftbase.dart';

// Future<void> seedDatabase(DriftBase db) async {
//   final count = await (db.select(db.profiles)..limit(1)).get();
//   if (count.isNotEmpty) return;

//   await db.transaction(() async {
//     const uTest = 'u0';
//     const uTho = 'u1';
//     const uDuc = 'u2';
//     const uLuan = 'u3';

//     await db.batch((b) {
//       b.insertAll(db.profiles, [
//         ProfilesCompanion.insert(
//           id: uTest,
//           profileId: 'p0',
//           username: 'test.user',
//           firstName: 'Test',
//           lastName: 'User',
//           avatarUrl: const Value(null),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//           visible: true,
//         ),
//         ProfilesCompanion.insert(
//           id: uTho,
//           profileId: 'p1',
//           username: 'tho.nguyen',
//           firstName: 'Thọ',
//           lastName: 'Nguyễn',
//           avatarUrl: const Value(null),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//           visible: true,
//         ),
//         ProfilesCompanion.insert(
//           id: uDuc,
//           profileId: 'p2',
//           username: 'duc.le',
//           firstName: 'Đức',
//           lastName: 'Lê',
//           avatarUrl: const Value(null),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//           visible: true,
//         ),
//         ProfilesCompanion.insert(
//           id: uLuan,
//           profileId: 'p3',
//           username: 'luan.duong',
//           firstName: 'Luân',
//           lastName: 'Dương',
//           avatarUrl: const Value(null),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//           visible: true,
//         ),
//       ]);
//     });

//     const fTho = 'f1';
//     const fDuc = 'f2';
//     const fLuan = 'f3';

//     await db.batch((b) {
//       b.insertAll(db.relations, [
//         RelationsCompanion.insert(
//           id: fTho,
//           aUserId: uTest,
//           bUserId: uTho,
//           status: 'accepted',
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         RelationsCompanion.insert(
//           id: fDuc,
//           aUserId: uTest,
//           bUserId: uDuc,
//           status: 'accepted',
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         RelationsCompanion.insert(
//           id: fLuan,
//           aUserId: uTest,
//           bUserId: uLuan,
//           status: 'accepted',
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//       ]);
//     });

//     const cTest = 'c0';
//     const cTho = 'c1';
//     const cDuc = 'c2';
//     const cLuan = 'c3';

//     await db.batch((b) {
//       b.insertAll(db.posts, [
//         PostsCompanion.insert(
//           id: cTest,
//           posterId: uTest,
//           imageUrl:
//               'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
//           caption: const Value('All day'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         PostsCompanion.insert(
//           id: cTho,
//           posterId: uTho,
//           imageUrl:
//               'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
//           caption: const Value('Morning'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         PostsCompanion.insert(
//           id: cDuc,
//           posterId: uDuc,
//           imageUrl:
//               'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
//           caption: const Value('Afternoon'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         PostsCompanion.insert(
//           id: cLuan,
//           posterId: uLuan,
//           imageUrl:
//               'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
//           caption: const Value('Evening'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//       ]);
//     });

//     const sTest = 's0';
//     const sTho = 's1';
//     const sDuc = 's2';
//     const sLuan = 's3';

//     await db.batch((b) {
//       b.insertAll(db.shares, [
//         SharesCompanion.insert(
//           id: sTest,
//           postId: cTest,
//           receiverId: uDuc,
//           emoji: const Value('😍'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         SharesCompanion.insert(
//           id: sTho,
//           postId: cTho,
//           receiverId: uTest,
//           emoji: const Value('🔥'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         SharesCompanion.insert(
//           id: sDuc,
//           postId: cDuc,
//           receiverId: uTest,
//           emoji: const Value('😂'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         SharesCompanion.insert(
//           id: sLuan,
//           postId: cLuan,
//           receiverId: uTest,
//           emoji: const Value('👍'),
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//       ]);
//     });

//     const m1 = 'm1';
//     const m2 = 'm2';
//     const m3 = 'm3';
//     const m4 = 'm4';

//     await db.batch((b) {
//       b.insertAll(db.messages, [
//         MessagesCompanion.insert(
//           id: m1,
//           senderId: uTest,
//           receiverId: uTho,
//           content: 'Amazing!',
//           shareId: const Value(sTho),
//           emoji: const Value('😂'),
//           seen: true,
//           available: true,
//           createdAt: DateTime.now()
//               .add(Duration(minutes: -15))
//               .millisecondsSinceEpoch,
//           updatedAt: DateTime.now()
//               .add(Duration(minutes: -15))
//               .millisecondsSinceEpoch,
//         ),
//         MessagesCompanion.insert(
//           id: m2,
//           senderId: uTho,
//           receiverId: uTest,
//           content: 'Yeah!',
//           shareId: const Value(null),
//           emoji: const Value(null),
//           seen: false,
//           available: true,
//           createdAt: DateTime.now().millisecondsSinceEpoch,
//           updatedAt: DateTime.now().millisecondsSinceEpoch,
//         ),
//         MessagesCompanion.insert(
//           id: m3,
//           senderId: uDuc,
//           receiverId: uTest,
//           content: 'This photo is awesome!',
//           shareId: const Value(sTest),
//           emoji: const Value('😍'),
//           seen: true,
//           available: true,
//           createdAt: DateTime.now()
//               .add(Duration(minutes: -20))
//               .millisecondsSinceEpoch,
//           updatedAt: DateTime.now()
//               .add(Duration(minutes: -20))
//               .millisecondsSinceEpoch,
//         ),
//         MessagesCompanion.insert(
//           id: m4,
//           senderId: uTest,
//           receiverId: uDuc,
//           content: 'Thanks bro',
//           shareId: const Value(null),
//           emoji: const Value(null),
//           seen: false,
//           available: true,
//           createdAt: DateTime.now()
//               .add(Duration(minutes: -5))
//               .millisecondsSinceEpoch,
//           updatedAt: DateTime.now()
//               .add(Duration(minutes: -5))
//               .millisecondsSinceEpoch,
//         ),
//       ]);
//     });
//   });
// }

import 'dart:async';
import 'package:sqflite/sqflite.dart';

Future<void> seedDatabase(Database db) async {
  await db.transaction((txn) async {
    await txn.delete('messages');
    await txn.delete('conversations');
    await txn.delete('shares');
    await txn.delete('closeups');
    await txn.delete('friends');
    await txn.delete('users');

    // ---------------- USERS ----------------
    await txn.insert('users', {
      'id': '1',
      'username': 'tho@email.com',
      'first_name': 'Thọ',
      'last_name': 'Nguyễn',
      'avatar_url': null,
    });
    await txn.insert('users', {
      'id': '2',
      'username': 'luan@email.com',
      'first_name': 'Luân',
      'last_name': 'Dương',
      'avatar_url': null,
    });
    await txn.insert('users', {
      'id': '3',
      'username': 'duc@email.com',
      'first_name': 'Đức',
      'last_name': 'Lê',
      'avatar_url': null,
    });

    // ---------------- FRIENDS ----------------
    // accepted=1, pending=0
    final createdAtFriends = _ms(DateTime(2025, 9, 16));
    await txn.insert('friends', {
      'a_user_id': '1',
      'b_user_id': '2',
      'status': 1, // accepted
      'created_at': createdAtFriends,
      'updated_at': null,
    });
    await txn.insert('friends', {
      'a_user_id': '1',
      'b_user_id': '3',
      'status': 1, // accepted
      'created_at': createdAtFriends,
      'updated_at': null,
    });
    await txn.insert('friends', {
      'a_user_id': '2',
      'b_user_id': '3',
      'status': 0, // pending
      'created_at': createdAtFriends,
      'updated_at': null,
    });

    // ---------------- CLOSEUPS (posts) ----------------
    // post 1/2/3
    await txn.insert('closeups', {
      'id': '1',
      'poster': '1',
      'image_url':
          'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
      'content': null,
      'created_at': _ms(DateTime(2025, 9, 16)),
    });
    await txn.insert('closeups', {
      'id': '2',
      'poster': '2',
      'image_url':
          'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
      'content': 'User 2 post',
      'created_at': _ms(DateTime(2025, 9, 16)),
    });
    await txn.insert('closeups', {
      'id': '3',
      'poster': '3',
      'image_url':
          'https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg',
      'content': 'User 3 post',
      'created_at': _ms(DateTime(2025, 9, 16)),
    });

    // ---------------- SHARES ----------------
    // shares: '1' = (post '2' -> receiver '1'), '2' = (post '3' -> receiver '1')
    // created_at:
    //  - share '1' trùng thời điểm message reply share (2025-09-16 18:00)
    //  - share '2' theo thời điểm post '3'
    await txn.insert('shares', {
      'id': '1',
      'closeup_id': '2',
      'receiver_id': '1',
      'emoji': null,
      'created_at': _ms(DateTime(2025, 9, 16, 18, 0)),
    });
    await txn.insert('shares', {
      'id': '2',
      'closeup_id': '3',
      'receiver_id': '1',
      'emoji': null,
      'created_at': _ms(DateTime(2025, 9, 16)),
    });

    // ---------------- CONVERSATIONS ----------------
    await txn.insert('conversations', {
      'id': '1',
      'a_user_id': '1',
      'b_user_id': '2',
      'a_last_read': _ms(DateTime(2025, 9, 16)),
      'b_last_read': _ms(DateTime(2025, 9, 16)),
    });
    await txn.insert('conversations', {
      'id': '2',
      'a_user_id': '1',
      'b_user_id': '3',
      'a_last_read': _ms(DateTime(2025, 9, 16)),
      'b_last_read': _ms(DateTime(2025, 9, 16)),
    });

    // ---------------- MESSAGES ----------------
    // status: 1=success
    // await txn.insert('messages', {
    //   'id': '1',
    //   'conversation_id': '1',
    //   'sender_id': '1',
    //   'content': 'Hi',
    //   'emoji': null,
    //   'closeup_reply_id': null,
    //   'status': 1,
    //   'created_at': _ms(DateTime(2025, 9, 16, 6, 0)),
    // });
    // await txn.insert('messages', {
    //   'id': '2',
    //   'conversation_id': '1',
    //   'sender_id': '2',
    //   'content': 'Hello',
    //   'emoji': '🙂',
    //   'closeup_reply_id': null,
    //   'status': 1,
    //   'created_at': _ms(DateTime(2025, 9, 16, 6, 1)),
    // });
    // await txn.insert('messages', {
    //   'id': '3',
    //   'conversation_id': '1',
    //   'sender_id': '1',
    //   'content': 'Wow',
    //   'emoji': null,
    //   'closeup_reply_id': '1', // reply tới share '1'
    //   'status': 1,
    //   'created_at': _ms(DateTime(2025, 9, 16, 18, 0)),
    // });
  });
}

int _ms(DateTime dt) => dt.millisecondsSinceEpoch;

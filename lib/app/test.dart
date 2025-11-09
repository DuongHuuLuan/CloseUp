import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';

void testLocal() async {
  final local = await LocalDataSource.getInstance();
  final db = local.db;

  final result = await db.customSelect('PRAGMA foreign_key_check').get();
  logd('ForeignKeyCheck', 'Result count: $result');

  final profiles = db.profiles;
  final profileList = await db.select(profiles).get();
  for (var item in profileList) {
    logd('ProfileLocal', 'userId: ${item.id}, username: ${item.username}');
  }

  final relation = db.relations;
  final relations = await db.select(relation).get();
  for (var item in relations) {
    logd(
      'RelationLocal',
      'aUserId: ${item.aUserId}, bUserId: ${item.bUserId}, status: ${item.status}',
    );
  }

  final message = db.messages;
  final messages = await db.select(message).get();
  for (var item in messages) {
    logd(
      'MessageLocal',
      'id: ${item.id}, senderId: ${item.senderId}, receiverId: ${item.receiverId}, content: ${item.content}',
    );
  }
}

void testRemote() async {
  final remote = await RemoteDataSource.getInstance();

  final pb = remote.pb;
  final profiles = await pb.collection('profiles').getFullList();
  for (var item in profiles) {
    logd(
      'ProfileRemote',
      'userId: ${item.get<String>('userId')}, username: ${item.get<String>('username')}',
    );
  }

  final relations = await pb.collection('relations').getFullList();
  for (var item in relations) {
    logd(
      'RelationRemote',
      'aUserId: ${item.get<String>('aUserId')}, bUserId: ${item.get<String>('bUserId')}, status: ${item.get<String>('status')}',
    );
  }

  final messages = await pb.collection('messages').getFullList();
  for (var item in messages) {
    logd(
      'MessageRemote',
      'id: ${item.id}, senderId: ${item.get<String>('senderId')}, receiverId: ${item.get<String>('receiverId')}, content: ${item.get<String>('content')}',
    );
  }
}

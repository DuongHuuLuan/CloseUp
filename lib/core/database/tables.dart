import 'package:drift/drift.dart';
import 'converters.dart';

@DataClassName('UserData')
class Users extends Table {
  TextColumn get id => text()();

  TextColumn get username => text().unique()();

  TextColumn get firstName => text().named('first_name')();

  TextColumn get lastName => text().named('last_name')();

  TextColumn get avatarUrl => text().named('avatar_url').nullable()();

  IntColumn get createdAt =>
      integer().named('created_at').map(EpochDateTimeConverter())();

  IntColumn get updatedAt =>
      integer().named('updated_at').map(EpochDateTimeConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FriendData')
class Friends extends Table {
  TextColumn get id => text()();

  TextColumn get aUserId => text().named('a_user_id').references(Users, #id)();

  TextColumn get bUserId => text().named('b_user_id').references(Users, #id)();

  IntColumn get status => integer().map(FriendStatusConverter())();

  IntColumn get createdAt =>
      integer().named('created_at').map(EpochDateTimeConverter())();

  IntColumn get updatedAt =>
      integer().named('updated_at').map(EpochDateTimeConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['UNIQUE(a_user_id, b_user_id)'];
}

@DataClassName('CloseupData')
class Closeups extends Table {
  TextColumn get id => text()();

  TextColumn get posterId => text().named('poster_id').references(Users, #id)();

  TextColumn get imageUrl => text().named('image_url')();

  TextColumn get caption => text().nullable()();

  IntColumn get createdAt =>
      integer().named('created_at').map(EpochDateTimeConverter())();

  IntColumn get updatedAt =>
      integer().named('updated_at').map(EpochDateTimeConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ShareData')
class Shares extends Table {
  TextColumn get id => text()();

  TextColumn get closeupId =>
      text().named('closeup_id').references(Closeups, #id)();

  TextColumn get receiverId =>
      text().named('receiver_id').references(Users, #id)();

  TextColumn get emoji => text().nullable()();

  IntColumn get createdAt =>
      integer().named('created_at').map(EpochDateTimeConverter())();

  IntColumn get updatedAt =>
      integer().named('updated_at').map(EpochDateTimeConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MessageData')
class Messages extends Table {
  TextColumn get id => text()();

  TextColumn get senderId => text().named('sender_id').references(Users, #id)();

  TextColumn get receiverId =>
      text().named('receiver_id').references(Users, #id)();

  TextColumn get content => text()();

  TextColumn get replyId =>
      text().named('reply_id').references(Shares, #id).nullable()();

  TextColumn get emoji => text().nullable()();

  IntColumn get status => integer().map(MessageStatusConverter())();

  IntColumn get createdAt =>
      integer().named('created_at').map(EpochDateTimeConverter())();

  IntColumn get updatedAt =>
      integer().named('updated_at').map(EpochDateTimeConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

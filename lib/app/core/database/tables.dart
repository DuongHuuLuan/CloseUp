import 'package:drift/drift.dart';

@DataClassName('ProfileData')
class Profiles extends Table {
  TextColumn get id => text()();

  TextColumn get profileId => text().named('profile_id').unique()();

  TextColumn get username => text().named('username').unique()();

  TextColumn get firstName => text().named('first_name')();

  TextColumn get lastName => text().named('last_name')();

  TextColumn get avatarUrl => text().named('avatar_url').nullable()();

  BoolColumn get visible => boolean().named('visible')();

  IntColumn get createdAt => integer().named('created_at')();

  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RelationData')
class Relations extends Table {
  TextColumn get id => text()();

  TextColumn get aUserId => text()
      .named('a_user_id')
      .references(Profiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get bUserId => text()
      .named('b_user_id')
      .references(Profiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get status => text().named('status')();

  IntColumn get createdAt => integer().named('created_at')();

  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['UNIQUE(a_user_id, b_user_id)'];
}

@DataClassName('PostData')
class Posts extends Table {
  TextColumn get id => text()();

  TextColumn get posterId => text()
      .named('poster_id')
      .references(Profiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get imageUrl => text().named('image_url')();

  TextColumn get caption => text().named('caption').nullable()();

  IntColumn get createdAt => integer().named('created_at')();

  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ShareData')
class Shares extends Table {
  TextColumn get id => text()();

  TextColumn get postId => text()
      .named('post_id')
      .references(Posts, #id, onDelete: KeyAction.cascade)();

  TextColumn get receiverId => text()
      .named('receiver_id')
      .references(Profiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get emoji => text().named('emoji').nullable()();

  IntColumn get createdAt => integer().named('created_at')();

  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MessageData')
class Messages extends Table {
  TextColumn get id => text()();

  TextColumn get senderId => text()
      .named('sender_id')
      .references(Profiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get receiverId => text()
      .named('receiver_id')
      .references(Profiles, #id, onDelete: KeyAction.cascade)();

  TextColumn get content => text().named('content')();

  TextColumn get shareId => text()
      .named('share_id')
      .references(Shares, #id, onDelete: KeyAction.setNull)
      .nullable()();

  TextColumn get emoji => text().named('emoji').nullable()();

  BoolColumn get seen => boolean().named('seen')();

  BoolColumn get available => boolean().named('available')();

  IntColumn get createdAt => integer().named('created_at')();

  IntColumn get updatedAt => integer().named('updated_at')();

  @override
  Set<Column> get primaryKey => {id};
}

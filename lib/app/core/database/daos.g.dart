// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daos.dart';

// ignore_for_file: type=lint
mixin _$UsersDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
}
mixin _$FriendsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $FriendsTable get friends => attachedDatabase.friends;
}
mixin _$PostsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $PostsTable get posts => attachedDatabase.posts;
}
mixin _$SharesDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $PostsTable get posts => attachedDatabase.posts;
  $SharesTable get shares => attachedDatabase.shares;
}
mixin _$ConversationsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $FriendsTable get friends => attachedDatabase.friends;
  $PostsTable get posts => attachedDatabase.posts;
  $SharesTable get shares => attachedDatabase.shares;
  $MessagesTable get messages => attachedDatabase.messages;
}
mixin _$MessagesDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $PostsTable get posts => attachedDatabase.posts;
  $SharesTable get shares => attachedDatabase.shares;
  $MessagesTable get messages => attachedDatabase.messages;
}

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
mixin _$CloseupsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $CloseupsTable get closeups => attachedDatabase.closeups;
}
mixin _$SharesDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $CloseupsTable get closeups => attachedDatabase.closeups;
  $SharesTable get shares => attachedDatabase.shares;
}
mixin _$ConversationsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $FriendsTable get friends => attachedDatabase.friends;
  $CloseupsTable get closeups => attachedDatabase.closeups;
  $SharesTable get shares => attachedDatabase.shares;
  $MessagesTable get messages => attachedDatabase.messages;
}
mixin _$MessagesDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $CloseupsTable get closeups => attachedDatabase.closeups;
  $SharesTable get shares => attachedDatabase.shares;
  $MessagesTable get messages => attachedDatabase.messages;
}

import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/converters.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/models/friend.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/message.dart';

extension LocalUserMapper on User {
  UsersCompanion toData() {
    return UsersCompanion(
      id: Value(id),
      username: Value(username),
      firstName: Value(firstName),
      lastName: Value(lastName),
      avatarUrl: Value(avatarUrl),
      createdAt: Value(createdAt.toInt()),
      updatedAt: Value(updatedAt.toInt()),
    );
  }
}

extension LocalUserDataMapper on UserData {
  User toDomain() {
    return User(
      id: id,
      username: username,
      firstName: firstName,
      lastName: lastName,
      avatarUrl: avatarUrl,
      createdAt: createdAt.toDateTime(),
      updatedAt: updatedAt.toDateTime(),
    );
  }
}

extension LocalFriendMapper on Friend {
  FriendsCompanion toData() {
    return FriendsCompanion(
      id: Value(id),
      aUserId: Value(aUserId),
      bUserId: Value(bUserId),
      status: Value(status.toInt()),
      createdAt: Value(createdAt.toInt()),
      updatedAt: Value(updatedAt.toInt()),
    );
  }
}

extension LocalFriendDataMapper on FriendData {
  Friend toDomain() {
    return Friend(
      id: id,
      aUserId: aUserId,
      bUserId: bUserId,
      status: status.toFriendStatus(),
      createdAt: createdAt.toDateTime(),
      updatedAt: updatedAt.toDateTime(),
    );
  }
}

extension LocalPostMapper on Post {
  PostsCompanion toData() {
    return PostsCompanion(
      id: Value(id),
      posterId: Value(posterId),
      imageUrl: Value(imageUrl),
      caption: Value(caption),
      createdAt: Value(createdAt.toInt()),
      updatedAt: Value(updatedAt.toInt()),
    );
  }
}

extension LocalPostDataMapper on PostData {
  Post toDomain() {
    return Post(
      id: id,
      posterId: posterId,
      imageUrl: imageUrl,
      caption: caption,
      createdAt: createdAt.toDateTime(),
      updatedAt: updatedAt.toDateTime(),
    );
  }
}

extension LocalShareMapper on Share {
  SharesCompanion toData() {
    return SharesCompanion(
      id: Value(id),
      postId: Value(postId),
      receiverId: Value(receiverId),
      emoji: Value(emoji),
      createdAt: Value(createdAt.toInt()),
      updatedAt: Value(updatedAt.toInt()),
    );
  }
}

extension LocalShareDataMapper on ShareData {
  Share toDomain() {
    return Share(
      id: id,
      postId: postId,
      receiverId: receiverId,
      emoji: emoji,
      createdAt: createdAt.toDateTime(),
      updatedAt: updatedAt.toDateTime(),
    );
  }
}

extension LocalMessageMapper on Message {
  MessagesCompanion toData() {
    return MessagesCompanion(
      id: Value(id),
      senderId: Value(senderId),
      receiverId: Value(receiverId),
      content: Value(content),
      shareId: Value(shareId),
      emoji: Value(emoji),
      status: Value(status.toInt()),
      createdAt: Value(createdAt.toInt()),
      updatedAt: Value(updatedAt.toInt()),
    );
  }
}

extension LocalMessageDataMapper on MessageData {
  Message toDomain() {
    return Message(
      id: id,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      shareId: shareId,
      emoji: emoji,
      status: status.toMessageStatus(),
      createdAt: createdAt.toDateTime(),
      updatedAt: updatedAt.toDateTime(),
    );
  }
}

import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/converters.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/models/friend.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/message.dart';

extension UserMapper on User {
  UsersCompanion toData() {
    return UsersCompanion(
      id: Value(id),
      username: Value(username),
      firstName: Value(firstName),
      lastName: Value(lastName),
      avatarUrl: Value(avatarUrl),
      createdAt: Value(dateTime.toSql(createdAt)),
      updatedAt: Value(dateTime.toSql(updatedAt)),
    );
  }
}

extension UserDataMapper on UserData {
  User toDomain() {
    return User(
      id: id,
      username: username,
      firstName: firstName,
      lastName: lastName,
      avatarUrl: avatarUrl,
      createdAt: dateTime.fromSql(createdAt),
      updatedAt: dateTime.fromSql(updatedAt),
    );
  }
}

extension FriendMapper on Friend {
  FriendsCompanion toData() {
    return FriendsCompanion(
      id: Value(id),
      aUserId: Value(aUserId),
      bUserId: Value(bUserId),
      status: Value(friendStatus.toSql(status)),
      createdAt: Value(dateTime.toSql(createdAt)),
      updatedAt: Value(dateTime.toSql(updatedAt)),
    );
  }
}

extension FriendDataMapper on FriendData {
  Friend toDomain() {
    return Friend(
      id: id,
      aUserId: aUserId,
      bUserId: bUserId,
      status: friendStatus.fromSql(status),
      createdAt: dateTime.fromSql(createdAt),
      updatedAt: dateTime.fromSql(updatedAt),
    );
  }
}

extension PostMapper on Post {
  PostsCompanion toData() {
    return PostsCompanion(
      id: Value(id),
      posterId: Value(posterId),
      imageUrl: Value(imageUrl),
      caption: Value(caption),
      createdAt: Value(dateTime.toSql(createdAt)),
      updatedAt: Value(dateTime.toSql(updatedAt)),
    );
  }
}

extension PostDataMapper on PostData {
  Post toDomain() {
    return Post(
      id: id,
      posterId: posterId,
      imageUrl: imageUrl,
      caption: caption,
      createdAt: dateTime.fromSql(createdAt),
      updatedAt: dateTime.fromSql(updatedAt),
    );
  }
}

extension ShareMapper on Share {
  SharesCompanion toData() {
    return SharesCompanion(
      id: Value(id),
      postId: Value(postId),
      receiverId: Value(receiverId),
      emoji: Value(emoji),
      createdAt: Value(dateTime.toSql(createdAt)),
      updatedAt: Value(dateTime.toSql(updatedAt)),
    );
  }
}

extension ShareDataMapper on ShareData {
  Share toDomain() {
    return Share(
      id: id,
      postId: postId,
      receiverId: receiverId,
      emoji: emoji,
      createdAt: dateTime.fromSql(createdAt),
      updatedAt: dateTime.fromSql(updatedAt),
    );
  }
}

extension MessageMapper on Message {
  MessagesCompanion toData() {
    return MessagesCompanion(
      id: Value(id),
      senderId: Value(senderId),
      receiverId: Value(receiverId),
      content: Value(content),
      shareId: Value(shareId),
      emoji: Value(emoji),
      status: Value(messageStatus.toSql(status)),
      createdAt: Value(dateTime.toSql(createdAt)),
      updatedAt: Value(dateTime.toSql(updatedAt)),
    );
  }
}

extension MessageDataMapper on MessageData {
  Message toDomain() {
    return Message(
      id: id,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      shareId: shareId,
      emoji: emoji,
      status: messageStatus.fromSql(status),
      createdAt: dateTime.fromSql(createdAt),
      updatedAt: dateTime.fromSql(updatedAt),
    );
  }
}

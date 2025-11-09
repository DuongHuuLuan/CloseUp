import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/converters.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/message.dart';

extension LocalProfileMapper on Profile {
  ProfilesCompanion toData() {
    return ProfilesCompanion(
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

extension LocalProfileDataMapper on ProfileData {
  Profile toDomain() {
    return Profile(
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

extension LocalRelationMapper on Relation {
  RelationsCompanion toData() {
    return RelationsCompanion(
      id: Value(id),
      aUserId: Value(aUserId),
      bUserId: Value(bUserId),
      status: Value(status.toInt()),
      createdAt: Value(createdAt.toInt()),
      updatedAt: Value(updatedAt.toInt()),
    );
  }
}

extension LocalRelationDataMapper on RelationData {
  Relation toDomain() {
    return Relation(
      id: id,
      aUserId: aUserId,
      bUserId: bUserId,
      status: status.toRelationStatus(),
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

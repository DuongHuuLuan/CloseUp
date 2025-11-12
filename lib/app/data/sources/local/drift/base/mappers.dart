import 'package:drift/drift.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:locket_clone/app/core/extensions/datetime_ext.dart';
import 'package:locket_clone/app/core/extensions/int_ext.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/message.dart';

extension ProfileToLocal on Profile {
  ProfilesCompanion toRow() {
    print('[DEBUG] toRow: id=$id, profileId=$profileId, avatarUrl=$avatarUrl');
    return ProfilesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      username: Value(username),
      firstName: Value(firstName),
      lastName: Value(lastName),
      avatarUrl: Value(avatarUrl),
      visible: Value(visible),
      createdAt: Value(createdAt.toUtcEpoch()),
      updatedAt: Value(updatedAt.toUtcEpoch()),
    );
  }
}

extension LocalToProfile on ProfileData {
  Profile toProfileModel() {
    return Profile(
      id: id,
      profileId: profileId,
      username: username,
      firstName: firstName,
      lastName: lastName,
      avatarUrl: avatarUrl,
      visible: visible,
      createdAt: createdAt.toLocalDateTime(),
      updatedAt: updatedAt.toLocalDateTime(),
    );
  }
}

extension FriendToLocal on Relation {
  RelationsCompanion toRow() {
    return RelationsCompanion(
      id: Value(id),
      aUserId: Value(aUserId),
      bUserId: Value(bUserId),
      status: Value(status),
      createdAt: Value(createdAt.toUtcEpoch()),
      updatedAt: Value(updatedAt.toUtcEpoch()),
    );
  }
}

extension LocalToFriend on RelationData {
  Relation toRelationModel() {
    return Relation(
      id: id,
      aUserId: aUserId,
      bUserId: bUserId,
      status: status,
      createdAt: createdAt.toLocalDateTime(),
      updatedAt: updatedAt.toLocalDateTime(),
    );
  }
}

extension PostToLocal on Post {
  PostsCompanion toRow() {
    return PostsCompanion(
      id: Value(id!),
      posterId: Value(posterId),
      imageUrl: Value(imageUrl),
      caption: Value(caption),
      createdAt: Value(createdAt.toUtcEpoch()),
      updatedAt: Value(updatedAt.toUtcEpoch()),
    );
  }
}

extension LocalToPost on PostData {
  Post toPostModel() {
    return Post(
      id: id,
      posterId: posterId,
      imageUrl: imageUrl,
      caption: caption,
      createdAt: createdAt.toLocalDateTime(),
      updatedAt: updatedAt.toLocalDateTime(),
    );
  }
}

extension ShareToLocal on Share {
  SharesCompanion toRow() {
    return SharesCompanion(
      id: Value(id),
      postId: Value(postId),
      receiverId: Value(receiverId),
      emoji: Value(emoji),
      createdAt: Value(createdAt.toUtcEpoch()),
      updatedAt: Value(updatedAt.toUtcEpoch()),
    );
  }
}

extension LocalToShare on ShareData {
  Share toShareModel() {
    return Share(
      id: id,
      postId: postId,
      receiverId: receiverId,
      emoji: emoji,
      createdAt: createdAt.toLocalDateTime(),
      updatedAt: updatedAt.toLocalDateTime(),
    );
  }
}

extension MessageToLocal on Message {
  MessagesCompanion toRow() {
    return MessagesCompanion(
      id: Value(id),
      senderId: Value(senderId),
      receiverId: Value(receiverId),
      content: Value(content),
      shareId: Value(shareId),
      emoji: Value(emoji),
      seen: Value(seen),
      available: Value(available),
      createdAt: Value(createdAt.toUtcEpoch()),
      updatedAt: Value(updatedAt.toUtcEpoch()),
    );
  }
}

extension LocalToMessage on MessageData {
  Message toMessageModel() {
    return Message(
      id: id,
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      shareId: shareId,
      emoji: emoji,
      seen: seen,
      available: available,
      createdAt: createdAt.toLocalDateTime(),
      updatedAt: updatedAt.toLocalDateTime(),
    );
  }
}

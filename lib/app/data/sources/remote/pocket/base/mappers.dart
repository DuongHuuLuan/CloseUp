import 'package:locket_clone/app/core/extensions/string_ext.dart';
import 'package:locket_clone/app/domain/models/message.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/relation.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:pocketbase/pocketbase.dart';

extension UserToRemote on User {
  Map<String, dynamic> toJson() {
    return {'email': email};
  }
}

extension RemoteToUser on RecordModel {
  User toUser() {
    return User(
      id: get<String>('id'),
      email: get<String>('email'),
      createdAt: get<String>('created').toLocalDateTime(),
      updatedAt: get<String>('updated').toLocalDateTime(),
    );
  }
}

extension ProfileToRemote on Profile {
  Map<String, dynamic> toJson() {
    return {
      'userId': id,
      'username': username,
      'firstName': firstName,
      'lastName': lastName,
      'visible': visible,
    };
  }
}

extension RemoteToProfile on RecordModel {
  Profile toProfile() {
    return Profile(
      id: get<String>('userId'),
      profileId: get<String>('id'),
      username: get<String>('username'),
      firstName: get<String>('firstName'),
      lastName: get<String>('lastName'),
      avatarUrl: get<String?>('avatarUrl')?.toNullable(),
      visible: get<bool>('visible'),
      createdAt: get<String>('created').toLocalDateTime(),
      updatedAt: get<String>('updated').toLocalDateTime(),
    );
  }
}

extension RelationToRemote on Relation {
  Map<String, dynamic> toJson() {
    return {'aUserId': aUserId, 'bUserId': bUserId, 'status': status};
  }
}

extension RemoteToRelation on RecordModel {
  Relation toRelation() {
    return Relation(
      id: get<String>('id'),
      aUserId: get<String>('aUserId'),
      bUserId: get<String>('bUserId'),
      status: get<String>('status'),
      createdAt: get<String>('created').toLocalDateTime(),
      updatedAt: get<String>('updated').toLocalDateTime(),
    );
  }
}

extension PostToRemote on Post {
  Map<String, dynamic> toJson() {
    return {
      'posterId': posterId,
      'caption': caption,
    };
  }
}

extension RemoteToPost on RecordModel {
  Post toPost() {
    return Post(
      id: get<String>('id'),
      posterId: get<String>('posterId'),
      caption: get<String?>('caption')?.toNullable(),
      imageUrl: get<String>('imageUrl'),
      createdAt: get<String>('created').toLocalDateTime(),
      updatedAt: get<String>('updated').toLocalDateTime(),
    );
  }
}

extension ShareToRemote on Share {
  Map<String, dynamic> toJson() {
    return {
      'postId': postId,
      'receiverId': receiverId,
      'emoji': emoji,
    };
  }
}

extension RemoteToShare on RecordModel {
  Share toShare() {
    return Share(
      id: get<String>('id'),
      postId: get<String>('postId'),
      receiverId: get<String>('receiverId'),
      emoji: get<String?>('emoji')?.toNullable(),
      createdAt: get<String>('created').toLocalDateTime(),
      updatedAt: get<String>('updated').toLocalDateTime(),
    );
  }
}

extension MessageToRemote on Message {
  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'shareId': shareId,
      'emoji': emoji,
      'seen': seen,
      'available': available,
    };
  }
}

extension RemoteToMessage on RecordModel {
  Message toMessage() {
    return Message(
      id: get<String>('id'),
      senderId: get<String>('senderId'),
      receiverId: get<String>('receiverId'),
      content: get<String>('content'),
      shareId: get<String?>('shareId')?.toNullable(),
      emoji: get<String?>('emoji')?.toNullable(),
      seen: get<bool>('seen'),
      available: get<bool>('available'),
      createdAt: get<String>('created').toLocalDateTime(),
      updatedAt: get<String>('updated').toLocalDateTime(),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:locket_clone/core/constants/strings.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:locket_clone/core/widgets/custom_avatar.dart';
import 'package:locket_clone/features/chat/models/message_item.dart';
import 'package:locket_clone/features/chat/views/widgets/message_list.dart';
import 'package:locket_clone/core/styles/fonts.dart';

class ChatRoomPage extends StatelessWidget {
  final String userId;
  final String name = "Huth";
  final String? avatarUrl = null;

  ChatRoomPage({super.key, required this.userId});

  final List<MessageItem> messages = [
    MessageItem(
      messageId: '1',
      text: 'Hello',
      timestamp: DateTime(2025, 9, 16, 19),
      isMine: true,
    ),
    MessageItem(
      messageId: '2',
      text: 'Dart',
      timestamp: DateTime(2025, 9, 16, 19, 1),
      isMine: true,
      emoji: '\u2764\uFE0F',
    ),
    MessageItem(
      messageId: '3',
      text: 'Hi',
      timestamp: DateTime(2025, 9, 16, 19, 2),
      isMine: false,
    ),
    MessageItem(
      messageId: '4',
      text: 'Flutter',
      timestamp: DateTime(2025, 9, 16, 19, 3),
      isMine: false,
      emoji: '\u2764\uFE0F',
    ),
    MessageItem(
      messageId: '5',
      text: 'Wow',
      timestamp: DateTime(2025, 9, 16, 19, 10),
      locketReply: LocketReply(
        locketId: '1',
        imageUrl:
            "https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg",
        timestamp: DateTime(2025, 9, 16, 18),
      ),
      isMine: false,
    ),
    MessageItem(
      messageId: '6',
      text: 'Nice',
      timestamp: DateTime(2025, 9, 16, 19, 11),
      locketReply: LocketReply(
        locketId: '1',
        imageUrl:
            "https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg",
        timestamp: DateTime(2025, 9, 16, 18),
      ),
      isMine: false,
    ),
    MessageItem(
      messageId: '7',
      text: 'Amazing',
      timestamp: DateTime(2025, 9, 16, 20),
      locketReply: LocketReply(
        locketId: '2',
        imageUrl:
            "https://tse1.mm.bing.net/th/id/OIP.Gl3QN94yfP5c7JLyI_-tQgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
        timestamp: DateTime(2025, 9, 16, 19),
      ),
      isMine: true,
    ),
    MessageItem(
      messageId: '8',
      text: 'Good',
      timestamp: DateTime(2025, 9, 16, 20, 01),
      locketReply: LocketReply(
        locketId: '2',
        imageUrl:
            "https://tse1.mm.bing.net/th/id/OIP.Gl3QN94yfP5c7JLyI_-tQgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
        timestamp: DateTime(2025, 9, 16, 19),
      ),
      isMine: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 8,
          children: [
            CustomAvatar(
              context: context,
              name: name,
              activated: true,
              diameter: 40,
              statusThick: 2,
            ),
            Text(name, style: AppFonts.style.headlineSmall.normal(context)),
          ],
        ),
      ),
      body: MessageList(
        name: name,
        avatarUrl: avatarUrl,
        activated: true,
        messages: messages,
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(10),
        height: 80,
        width: double.infinity,
        child: TextField(
          decoration: InputDecoration(
            hintText: AppStrings.chatInputPlaceHolder,
            filled: true,
            fillColor: colors.onInverseSurface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ),
    );
  }
}

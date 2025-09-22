import 'package:locket_clone/features/chat/models/chat_model.dart';
import 'package:locket_clone/features/chat/repositories/chat_repo.dart';

class TestChatRepoImpl implements ChatRepository {
  @override
  Future<List<ChatModel>> getChats() {
    return Future.value([
      ChatModel(userId: '1', name: "Đào Lửa", info: null),
      ChatModel(
        userId: '2',
        name: "Đạo Đức",
        info: ChatInfo(
          lastMessage: 'What???',
          lastTime: DateTime(2025, 9, 16),
          unread: true,
        ),
      ),
      ChatModel(userId: '1', name: "Đào Lửa", info: null),
      ChatModel(
        userId: '2',
        name: "Đạo Đức",
        info: ChatInfo(
          lastMessage: 'What???',
          lastTime: DateTime(2025, 9, 16),
          unread: true,
        ),
      ),
    ]);
  }
}

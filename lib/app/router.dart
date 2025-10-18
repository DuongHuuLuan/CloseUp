import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/core/data/repositories/closeup_repo_imp.dart';
import 'package:locket_clone/core/data/repositories/conversation_repo_impl.dart';
import 'package:locket_clone/core/data/repositories/friend_repo_impl.dart';
import 'package:locket_clone/core/data/repositories/message_repo_impl.dart';
import 'package:locket_clone/core/database/daos.dart';
import 'package:locket_clone/features/chat/viewmodels/conversation_vm.dart';
import 'package:locket_clone/features/chat/viewmodels/message_vm.dart';
import 'package:locket_clone/features/chat/views/chat_room_page.dart';
import 'package:locket_clone/features/home/viewmodels/closeup_vm.dart';
import 'package:locket_clone/features/home/views/edit_photo_page.dart';
import 'package:locket_clone/features/home/views/history_page.dart';
import 'package:locket_clone/features/home/views/home_page.dart';
import 'package:locket_clone/features/settings/repositories/profile_repo.dart';
import 'package:locket_clone/features/settings/viewmodels/profile_vm.dart';
import 'package:provider/provider.dart';
import '../features/auth/login_page.dart';
import '../features/auth/register_page.dart';
import '../features/chat/views/chat_page.dart';
import '../features/friends/friend_page.dart';
import '../features/settings/views/settings_page.dart';
import '../features/auth/opening_page.dart';
import '../features/others/about_us_page.dart';
import '../features/others/faq_page.dart';
import '../features/others/explore_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      pageBuilder: (context, state) {
        final currentUserId = context.read<String>();
        final closeupsDao = context.read<CloseupsDao>();

        final repo = CloseupRepoImp(closeupsDao);

        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) => CloseUpViewModel(repo, userId: currentUserId),
            child: HomePage(),
          ),
        );
      },
    ),

    GoRoute(
      path: '/opening',
      name: 'opening',
      builder: (context, state) => const OpeningPage(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/chat',
      name: 'chat',
      builder: (context, state) {
        final currentUserId = Provider.of<String>(context, listen: false);
        final conversationsDao = Provider.of<ConversationsDao>(
          context,
          listen: false,
        );
        final conversationRepo = ConversationRepoImpl(
          dao: conversationsDao,
          currentUserId: currentUserId,
        );
        return ChangeNotifierProvider(
          create: (_) => ConversationViewModel(conversationRepo)..load(),
          child: const ChatPage(),
        );
      },
    ),
    GoRoute(
      path: '/chat/:partnerId',
      name: 'chatRoom',
      builder: (context, state) {
        final currentUserId = Provider.of<String>(context, listen: false);
        final messagesDao = Provider.of<MessagesDao>(context, listen: false);
        final messageRepo = MessageRepoImpl(
          messagesDao: messagesDao,
          currentUserId: currentUserId,
        );
        final friendsDao = Provider.of<FriendsDao>(context, listen: false);
        final friendRepo = FriendRepoImpl(
          dao: friendsDao,
          currentUserId: currentUserId,
        );
        final partnerId = state.pathParameters['partnerId'];
        if (partnerId == null) return HomePage();
        return ChangeNotifierProvider(
          create: (_) =>
              MessageViewModel(friendRepo, messageRepo, partnerId)..load(),
          child: const ChatRoomPage(),
        );
      },
    ),
    GoRoute(
      path: '/setting',
      name: 'setting',
      pageBuilder: (context, state) {
        final profileRepo = context.read<ProfileRepository>();

        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) => ProfileViewModel(profileRepo),
            child: const SettingPage(),
          ),
        );
      },
    ),
    GoRoute(
      path: '/friend',
      name: 'friend',
      builder: (context, state) => const FriendPage(),
    ),
    GoRoute(
      path: '/edit_photo',
      name: 'edit_photo',
      builder: (context, state) => const EditPhotoPage(),
    ),
    GoRoute(
      path: '/about_us',
      name: 'about_us',
      builder: (context, state) => const AboutUsPage(),
    ),
    GoRoute(
      path: '/faq',
      name: 'faq',
      builder: (context, state) => const FaqPage(),
    ),
    GoRoute(
      path: '/history',
      name: 'history',
      builder: (context, state) => const HistoryPage(),
    ),
    GoRoute(
      path: '/explore',
      name: 'explore',
      builder: (context, state) => const ExplorePage(),
    ),
  ],
);

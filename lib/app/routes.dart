import 'package:go_router/go_router.dart';
import 'package:locket_clone/features/chat/views/chat_room_page.dart';
import '../features/authentication/login_page.dart';
import '../features/authentication/register_page.dart';
import '../features/home/home_page.dart';
import '../features/chat/views/chat_page.dart';
import '../features/friends/friend_page.dart';
import '../features/settings/settings_page.dart';
import '../features/authentication/opening_page.dart';
import '../features/home/edit_photo_page.dart';
import '../features/home/history_page.dart';
import '../features/others/about_us_page.dart';
import '../features/others/faq_page.dart';
import '../features/others/explore_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/opening',
      name: 'opening',
      builder: (context, state) => const OpeningPage(),
    ),
    GoRoute(path: '/', name: 'home', builder: (context, state) => HomePage()),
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
      builder: (context, state) => const ChatPage(),
    ),
    GoRoute(
      path: '/chat/:userId',
      name: 'chatRoom',
      builder: (context, state) {
        final userId = state.pathParameters['userId']!;
        return ChatRoomPage(userId: userId);
      },
    ),
    GoRoute(
      path: '/setting',
      name: 'setting',
      builder: (context, state) => const SettingPage(),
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

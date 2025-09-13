import 'package:go_router/go_router.dart';
import '../features/authentication/login_page.dart';
import '../features/authentication/register_page.dart';
import '../features/home/home_page.dart';
import '../features/friends/chat_page.dart';
import '../features/friends/friend_page.dart';
import '../features/settings/settings_page.dart';
import '../features/authentication/opening_page.dart';
import '../features/home/edit_photo_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/opening',
      name: 'opening',
      builder: (context, state) => const OpeningPage(),
    ),
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomePage(),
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
      builder: (context, state) => const ChatPage(),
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
      path: '/editphoto',
      name: 'editphoto',
      builder: (context, state) => const EditPhotoPage(),
    ),
  ],
);

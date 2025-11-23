import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/auth_repo.dart';
import 'package:locket_clone/app/domain/repositories/message_repo.dart';
import 'package:locket_clone/app/domain/repositories/other_repo.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/domain/repositories/share_repo.dart';
import 'package:locket_clone/app/manager.dart';
import 'package:locket_clone/app/presentation/auth/viewmodels/auth_vm.dart';
import 'package:locket_clone/app/presentation/auth/views/first_login.dart';
import 'package:locket_clone/app/presentation/auth/views/login_page.dart';
import 'package:locket_clone/app/presentation/auth/views/opening_page.dart';
import 'package:locket_clone/app/presentation/auth/views/register_page.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/chat_vm.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/conversation_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/chat_page.dart';
import 'package:locket_clone/app/presentation/chat/views/conversation_page.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:locket_clone/app/presentation/friends/views/friend_page.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/edit_vm.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/home/views/history_page.dart';
import 'package:locket_clone/app/presentation/home/views/home_page.dart';
import 'package:locket_clone/app/presentation/home/views/post_detail_page.dart';
import 'package:locket_clone/app/presentation/home/views/edit_photo_page.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/open_source_vm.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/privacy_vm.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/terms_vm.dart';
import 'package:locket_clone/app/presentation/others/views/about_page.dart';
import 'package:locket_clone/app/presentation/others/views/blocked_page.dart';
import 'package:locket_clone/app/presentation/others/views/visible_page.dart';
import 'package:locket_clone/app/presentation/others/views/widgets/open_source_licenses_page.dart';
import 'package:locket_clone/app/presentation/others/views/widgets/privacy_policy_page.dart';
import 'package:locket_clone/app/presentation/others/views/widgets/terms_of_use_page.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/log_vm.dart';
import 'package:locket_clone/app/presentation/others/views/log_page.dart';
import 'package:locket_clone/app/presentation/others/views/plugin_page.dart';
import 'package:locket_clone/app/presentation/others/views/how_to_addplugin.dart';
import 'package:locket_clone/app/presentation/others/viewmodels/faq_vm.dart';
import 'package:locket_clone/app/presentation/others/views/faq_page.dart';
import 'package:locket_clone/app/presentation/others/views/splash_screen.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/settings/views/bug_report_page.dart';
import 'package:locket_clone/app/presentation/settings/views/installed_plugin_page.dart';
import 'package:locket_clone/app/presentation/settings/views/proposal_page.dart';
import 'package:locket_clone/app/presentation/settings/views/settings_page.dart';
import 'package:locket_clone/app/presentation/shared/custom_transitions.dart';
import 'package:provider/provider.dart';

class AppRouter {
  static final navigatorKey = GlobalKey<NavigatorState>();

  static BuildContext? get context => navigatorKey.currentContext;

  static final initialLocation = '/auto-login';

  static final routes = [
    GoRoute(
      path: '/auto-login',
      name: 'autoLogin',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/auth',
      name: 'auth',
      builder: (context, state) {
        final authRepo = context.read<AuthRepository>();
        return ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepo),
          child: const OpeningPage(),
        );
      },
    ),
    GoRoute(
      path: '/first-login',
      name: 'firstLogin',
      builder: (context, state) {
        final authRepo = context.read<AuthRepository>();
        return ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepo),
          child: const FirstLogin(),
        );
      },
    ),
    GoRoute(
      path: '/',
      name: 'home',
      pageBuilder: (context, state) {
        final postRepo = context.read<PostRepository>();
        final shareRepo = context.read<ShareRepository>();
        final relationRepo = context.read<RelationRepository>();
        final profileRepo = context.read<ProfileRepository>();
        return buildPageWithTransition(
          // hiệu ứng mặc định
          context: context,
          state: state,
          child: FutureBuilder(
            future: CameraProvider().initCamera(),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              return MultiProvider(
                providers: [
                  ChangeNotifierProvider(create: (_) => CameraProvider()),
                  ChangeNotifierProvider<PageControllerProvider>(
                    create: (_) => PageControllerProvider(),
                  ),
                  ChangeNotifierProvider(
                    create: (context) => HomeViewModel(
                      postRepo,
                      shareRepo,
                      relationRepo,
                      profileRepo,
                    ),
                  ),
                ],
                child: const HomePage(),
              );
            },
          ),
        );
      },
    ),

    GoRoute(
      path: '/history',
      name: 'history',
      pageBuilder: (context, state) {
        final homeVm = state.extra as HomeViewModel;

        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.fade, // hiệu ứng mờ dần
          transitionDuration: const Duration(milliseconds: 500),
          child: ChangeNotifierProvider.value(
            value: homeVm,
            child: const HistoryPage(),
          ),
        );
      },
    ),

    GoRoute(
      path: '/post_detail',
      name: 'post_detail',
      pageBuilder: (context, state) {
        final sentPost =
            state.extra as ({Post post, Profile user, List<Share> shares});

        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.fade,
          transitionDuration: const Duration(milliseconds: 500),
          child: PostDetailPage(sentPost: sentPost),
        );
      },
    ),

    GoRoute(
      path: '/opening',
      name: 'opening',
      pageBuilder: (context, state) => buildPageWithTransition(
        context: context,
        state: state,
        child: const OpeningPage(),
      ),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      pageBuilder: (context, state) => buildPageWithTransition(
        context: context,
        state: state,
        child: const LoginPage(),
      ),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      pageBuilder: (context, state) => buildPageWithTransition(
        context: context,
        state: state,
        child: const RegisterPage(),
      ),
    ),

    GoRoute(
      path: '/chat',
      name: 'chat',
      pageBuilder: (context, state) {
        final messageRepo = context.read<MessageRepository>();
        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.scale, // hiệu ứng phóng to
          transitionDuration: const Duration(milliseconds: 400),
          child: ChangeNotifierProvider(
            create: (_) => ChatViewModel(messageRepo),
            child: const ChatPage(),
          ),
        );
      },
    ),
    GoRoute(
      path: '/conversation/:partnerId',
      name: 'conversation',
      pageBuilder: (context, state) {
        final profileRepo = context.read<ProfileRepository>();
        final messageRepo = context.read<MessageRepository>();
        final partnerId = state.pathParameters['partnerId'];

        if (partnerId == null) {
          return const MaterialPage(child: SizedBox.shrink());
        }

        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.scale,
          transitionDuration: const Duration(milliseconds: 500),
          child: ChangeNotifierProvider(
            create: (_) =>
                ConversationViewModel(profileRepo, messageRepo, partnerId)
                  ..load(),
            child: const SafeArea(child: ConversationPage()),
          ),
        );
      },
    ),

    //
    GoRoute(
      path: '/setting',
      name: 'setting',
      pageBuilder: (context, state) {
        final authRepo = context.read<AuthRepository>();
        final profileRepo = context.read<ProfileRepository>();
        final relationRepo = context.read<RelationRepository>();
        final otherRepo = context.read<OtherRepository>();
        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.slide, // Sử dụng hiệu ứng mặc định
          transitionDuration: const Duration(milliseconds: 500),
          child: ChangeNotifierProvider(
            create: (_) => SettingsViewModel(
              authRepo,
              profileRepo,
              relationRepo,
              otherRepo,
            ),
            child: const SettingPage(),
          ),
        );
      },
      routes: [
        GoRoute(
          path: 'how_to_add_plugin',
          name: 'how_to_add_plugin',
          // từ phải sang trái
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            child: const HowToAddPlugin(),
          ),
        ),
        GoRoute(
          path: 'installed_plugins',
          name: 'installed_plugins',
          pageBuilder: (context, state) {
            final authRepo = context.read<AuthRepository>();
            final profileRepo = context.read<ProfileRepository>();
            final relationRepo = context.read<RelationRepository>();
            final otherRepo = context.read<OtherRepository>();
            // hiệu ứng slide từ phải sang trái
            return buildPageWithTransition(
              context: context,
              state: state,
              type: TransitionType.slide,
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(
                  authRepo,
                  profileRepo,
                  relationRepo,
                  otherRepo,
                ),
                child: const InstalledPluginsPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'bug_report',
          name: 'bug_report',
          pageBuilder: (context, state) {
            final authRepo = context.read<AuthRepository>();
            final profileRepo = context.read<ProfileRepository>();
            final relationRepo = context.read<RelationRepository>();
            final otherRepo = context.read<OtherRepository>();
            // hiệu ứng phóng to
            return buildPageWithTransition(
              context: context,
              state: state,
              type: TransitionType.scale,
              transitionDuration: const Duration(milliseconds: 500),
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(
                  authRepo,
                  profileRepo,
                  relationRepo,
                  otherRepo,
                ),
                child: const BugReportPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'proposal',
          name: 'proposal',
          pageBuilder: (context, state) {
            final authRepo = context.read<AuthRepository>();
            final profileRepo = context.read<ProfileRepository>();
            final relationRepo = context.read<RelationRepository>();
            final otherRepo = context.read<OtherRepository>();
            return buildPageWithTransition(
              context: context,
              state: state,
              type: TransitionType.scale, // hiệu ứng phóng to
              transitionDuration: const Duration(milliseconds: 500),
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(
                  authRepo,
                  profileRepo,
                  relationRepo,
                  otherRepo,
                ),
                child: const ProposalPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'log',
          name: 'log',
          pageBuilder: (context, state) {
            final otherRepo = context.read<OtherRepository>();
            // hiệu ứng slide từ phải qua trái
            return buildPageWithTransition(
              context: context,
              state: state,
              child: ChangeNotifierProvider(
                create: (_) => LogsViewModel(otherRepo),
                child: const LogPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'visible',
          name: 'visible',
          pageBuilder: (context, state) {
            final authRepo = context.read<AuthRepository>();
            final profileRepo = context.read<ProfileRepository>();
            final relationRepo = context.read<RelationRepository>();
            final otherRepo = context.read<OtherRepository>();
            return buildPageWithTransition(
              context: context,
              state: state,
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(
                  authRepo,
                  profileRepo,
                  relationRepo,
                  otherRepo,
                ),
                child: VisiblePage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'blocked',
          name: 'blocked',
          builder: (context, state) {
            final authRepo = context.read<AuthRepository>();
            final profileRepo = context.read<ProfileRepository>();
            final relationRepo = context.read<RelationRepository>();
            final otherRepo = context.read<OtherRepository>();
            return ChangeNotifierProvider(
              create: (_) => SettingsViewModel(
                authRepo,
                profileRepo,
                relationRepo,
                otherRepo,
              ),
              child: const BlockedPage(),
            );
          },
        ),
      ],
    ),

    GoRoute(
      path: '/friend',
      name: 'friend',
      pageBuilder: (context, state) {
        final profileRepo = context.read<ProfileRepository>();
        final relationRepo = context.read<RelationRepository>();
        // hiệu ứng từ phải qua trái
        return buildPageWithTransition(
          context: context,
          state: state,
          child: ChangeNotifierProvider(
            create: (_) => FriendViewModel(profileRepo, relationRepo),
            child: const FriendPage(),
          ),
        );
      },
    ),

    GoRoute(
      path: '/edit_photo',
      name: 'edit_photo',
      pageBuilder: (context, state) {
        final imagePath = state.extra is String ? state.extra as String : null;
        final postRepo = context.read<PostRepository>();

        return buildPageWithTransition(
          context: context,
          state: state,
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider(
                create: (_) => FriendViewModel(
                  context.read<ProfileRepository>(),
                  context.read<RelationRepository>(),
                ),
              ),
              Provider(create: (_) => context.read<PostRepository>()),
              Provider(create: (_) => context.read<ProfileRepository>()),
            ],
            child: ChangeNotifierProvider(
              create: (_) => EditViewModel(postRepo),
              child: EditPhotoPage(imagePath: imagePath),
            ),
          ),
        );
      },
    ),

    GoRoute(
      path: '/about_us',
      name: 'about_us',

      // hiệu ứng phóng to
      pageBuilder: (context, state) => buildPageWithTransition(
        context: context,
        state: state,
        type: TransitionType.scale,
        transitionDuration: const Duration(milliseconds: 500),
        child: const AboutPage(),
      ),
      routes: [
        GoRoute(
          path: 'privacy',
          name: 'privacy_policy',
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            type: TransitionType.rotate, // hiệu ứng xoay
            transitionDuration: const Duration(milliseconds: 500),
            child: ChangeNotifierProvider(
              create: (_) => PrivacyViewModel(),
              child: const PrivacyPolicyPage(),
            ),
          ),
        ),
        GoRoute(
          path: 'terms',
          name: 'terms_of_use',
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            type: TransitionType.size, // thay đổi kích thước
            transitionDuration: const Duration(milliseconds: 500),
            child: ChangeNotifierProvider(
              create: (_) => TermsViewModel(),
              child: const TermsOfUsePage(),
            ),
          ),
        ),
        GoRoute(
          path: 'licenses',
          name: 'open_source_licenses',
          // hieu ung mac dinh
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            child: ChangeNotifierProvider(
              create: (_) => OpenSourceViewModel(),
              child: const OpenSourceLicensesPage(),
            ),
          ),
        ),
      ],
    ),

    GoRoute(
      path: '/faq',
      name: 'faq',
      pageBuilder: (context, state) {
        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.size, // Sử dụng hiệu ứng SIZE
          transitionDuration: const Duration(milliseconds: 400),
          child: ChangeNotifierProvider(
            create: (_) => FaqViewModel(),
            child: const FaqPage(),
          ),
        );
      },
    ),

    GoRoute(
      path: '/plugin',
      name: 'plugin',
      pageBuilder: (context, state) {
        final authRepo = context.read<AuthRepository>();
        final profileRepo = context.read<ProfileRepository>();
        final relationRepo = context.read<RelationRepository>();
        final otherRepo = context.read<OtherRepository>();
        // hieu ung mac dinh
        return buildPageWithTransition(
          context: context,
          state: state,
          child: ChangeNotifierProvider(
            create: (_) => SettingsViewModel(
              authRepo,
              profileRepo,
              relationRepo,
              otherRepo,
            ),
            child: const PluginPage(),
          ),
        );
      },
    ),
  ];

  static GoRouter setup(Listenable? refreshListenable) => GoRouter(
    initialLocation: initialLocation,
    navigatorKey: navigatorKey,
    refreshListenable: refreshListenable,
    redirect: (context, state) async {
      final appManager = context.read<AppManager>();
      final isAtAuthScreen = state.fullPath == '/auth';
      final isAtSplashScreen = state.fullPath == '/auto-login';
      final isAtFirstLogin = state.fullPath == '/first-login';

      logd('Router', 'Path: ${state.fullPath}, Status: ${appManager.status}');

      switch (appManager.status) {
        case AuthStatus.unknown:
          return isAtSplashScreen ? '/auto-login' : null;
        case AuthStatus.unauthenticated:
          return isAtAuthScreen ? null : '/auth';
        case AuthStatus.authenticated:
          {
            final hasProfile = await appManager.hasProfile();
            final isNotUserScreen =
                (isAtAuthScreen || isAtSplashScreen || isAtFirstLogin);
            return isNotUserScreen && hasProfile
                ? '/'
                : isNotUserScreen
                ? '/first-login'
                : null;
          }
      }
    },
    routes: routes,
  );
}

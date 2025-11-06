import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/data/repositories/post_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/conversation_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/friend_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/message_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/profile_repo_impl.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/review.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/user.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/auth/views/login_page.dart';
import 'package:locket_clone/app/presentation/auth/views/opening_page.dart';
import 'package:locket_clone/app/presentation/auth/views/register_page.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/conversation_vm.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/message_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/chat_page.dart';
import 'package:locket_clone/app/presentation/chat/views/chat_room_page.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:locket_clone/app/presentation/friends/views/friend_page.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';

import 'package:locket_clone/app/presentation/home/views/helper/camera_provider.dart';
import 'package:locket_clone/app/presentation/home/views/helper/new_posts_notifier.dart';
import 'package:locket_clone/app/presentation/home/views/helper/page_controller_provider.dart';
import 'package:locket_clone/app/presentation/home/views/history_page.dart';
import 'package:locket_clone/app/presentation/home/views/home_page.dart';
import 'package:locket_clone/app/presentation/home/views/post_detail_page.dart';
import 'package:locket_clone/app/presentation/home/views/edit_photo_page.dart';
import 'package:locket_clone/app/presentation/others/about/viewmodels/open_source_vm.dart';
import 'package:locket_clone/app/presentation/others/about/viewmodels/privacy_vm.dart';
import 'package:locket_clone/app/presentation/others/about/viewmodels/terms_vm.dart';
import 'package:locket_clone/app/presentation/others/about/views/about_page.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/open_source_licenses_page.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/privacy_policy_page.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/terms_of_use_page.dart';
import 'package:locket_clone/app/presentation/others/logs/viewmodels/log_vm.dart';
import 'package:locket_clone/app/presentation/others/logs/views/log_page.dart';
import 'package:locket_clone/app/presentation/others/plugin/views/plugin_page.dart';
import 'package:locket_clone/app/presentation/others/plugin/views/how_to_addplugin.dart';
import 'package:locket_clone/app/presentation/others/faq/viewmodels/faq_vm.dart';
import 'package:locket_clone/app/presentation/others/faq/views/faq_page.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/settings/views/bug_report_page.dart';
import 'package:locket_clone/app/presentation/settings/views/installed_plugin_page.dart';
import 'package:locket_clone/app/presentation/settings/views/proposal_page.dart';
import 'package:locket_clone/app/presentation/settings/views/settings_page.dart';
import 'package:provider/provider.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      pageBuilder: (context, state) {
        final currentUserId = Provider.of<String>(context, listen: false);
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final postRepo = PostRepoImpl(localDataSource.db, currentUserId);
        final friendRepo = FriendRepoImpl(localDataSource.db, currentUserId);
        return MaterialPage(
          child: FutureBuilder(
            future: CameraProvider().initCamera(),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              // Khi init xong -> build HomePage
              return MultiProvider(
                providers: [
                  ChangeNotifierProvider(create: (_) => NewPostsNotifier()),
                  ChangeNotifierProvider(create: (_) => CameraProvider()),
                  ChangeNotifierProvider<PageControllerProvider>(
                    create: (_) => PageControllerProvider(),
                  ),
                  ChangeNotifierProvider(
                    create: (context) => HomeViewModel(
                      postRepo,
                      Provider.of<NewPostsNotifier>(context, listen: false),
                    ),
                  ),
                  ChangeNotifierProvider(
                    create: (_) => FriendViewModel(friendRepo),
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
        // Lấy HomeViewModel từ extra (được truyền từ HomePage)
        final homeVm = state.extra as HomeViewModel;

        return MaterialPage(
          child: ChangeNotifierProvider.value(
            value: homeVm,
            child: const HistoryPage(),
          ),
        );
      },
    ), // lib/app/router.dart
    // lib/app/router.dart
    GoRoute(
      path: '/post_detail',
      name: 'post_detail',
      pageBuilder: (context, state) {
        final sentPost =
            state.extra as ({Post post, User user, List<Share> shares});
        return MaterialPage(child: PostDetailPage(sentPost: sentPost));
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
      pageBuilder: (context, state) {
        final currentUserId = Provider.of<String>(context, listen: false);
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final conversationRepo = ConversationRepoImpl(
          localDataSource.db,
          currentUserId,
        );
        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) => ConversationViewModel(conversationRepo)..load(),
            child: const ChatPage(),
          ),
        );
      },
    ),
    GoRoute(
      path: '/chat/:partnerId',
      name: 'chatRoom',
      pageBuilder: (context, state) {
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final currentUserId = Provider.of<String>(context, listen: false);
        final friendRepo = FriendRepoImpl(localDataSource.db, currentUserId);
        final messageRepo = MessageRepoImpl(localDataSource.db, currentUserId);
        final partnerId = state.pathParameters['partnerId'];

        if (partnerId == null) {
          return const MaterialPage(child: SizedBox.shrink());
        }

        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) =>
                MessageViewModel(friendRepo, messageRepo, partnerId)..load(),
            child: const ChatRoomPage(),
          ),
        );
      },
    ),

    GoRoute(
      path: '/setting',
      name: 'setting',
      pageBuilder: (context, state) {
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final currentUserId = Provider.of<String>(context, listen: false);
        final profileRepo = ProfileRepoImpl(localDataSource.db, currentUserId);
        final reviewApp = Review();
        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) => SettingsViewModel(profileRepo, reviewApp),
            child: const SettingPage(),
          ),
        );
      },
      routes: [
        GoRoute(
          path: 'how_to_add_plugin',
          name: 'how_to_add_plugin',
          builder: (context, state) => const HowToAddPlugin(),
        ),
        GoRoute(
          path: 'installed_plugins',
          name: 'installed_plugins',
          pageBuilder: (context, state) {
            final localDataSource = Provider.of<LocalDataSource>(
              context,
              listen: false,
            );
            final currentUserId = Provider.of<String>(context, listen: false);
            final profileRepo = ProfileRepoImpl(
              localDataSource.db,
              currentUserId,
            );
            final reviewApp = Review();
            return MaterialPage(
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(profileRepo, reviewApp),
                child: const InstalledPluginsPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'bug_report',
          name: 'bug_report',
          pageBuilder: (context, state) {
            final localDataSource = Provider.of<LocalDataSource>(
              context,
              listen: false,
            );
            final currentUserId = Provider.of<String>(context, listen: false);
            final profileRepo = ProfileRepoImpl(
              localDataSource.db,
              currentUserId,
            );
            final reviewApp = Review();
            return MaterialPage(
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(profileRepo, reviewApp),
                child: const BugReportPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'proposal',
          name: 'proposal',
          pageBuilder: (context, state) {
            final localDataSource = Provider.of<LocalDataSource>(
              context,
              listen: false,
            );
            final currentUserId = Provider.of<String>(context, listen: false);
            final profileRepo = ProfileRepoImpl(
              localDataSource.db,
              currentUserId,
            );
            final reviewApp = Review();
            return MaterialPage(
              child: ChangeNotifierProvider(
                create: (_) => SettingsViewModel(profileRepo, reviewApp),
                child: const ProposalPage(),
              ),
            );
          },
        ),
        GoRoute(
          path: 'log',
          name: 'log',
          pageBuilder: (context, state) {
            final localDataSource = Provider.of<LocalDataSource>(
              context,
              listen: false,
            );
            final currentUserId = Provider.of<String>(context, listen: false);
            final profileRepo = ProfileRepoImpl(
              localDataSource.db,
              currentUserId,
            );
            return MaterialPage(
              child: ChangeNotifierProvider(
                create: (_) => LogsViewModel(profileRepo)..loadLogs(),
                child: const LogPage(),
              ),
            );
          },
        ),
      ],
    ),
    GoRoute(
      path: '/friend',
      name: 'friend',
      pageBuilder: (context, state) {
        final currentUserId = Provider.of<String>(context, listen: false);
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final friendRepo = FriendRepoImpl(localDataSource.db, currentUserId);

        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) => FriendViewModel(friendRepo),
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
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final currentUserId = Provider.of<String>(context, listen: false);
        final postRepo = PostRepoImpl(localDataSource.db, currentUserId);

        return MaterialPage(
          child: Provider<PostRepository>.value(
            value: postRepo,
            child: EditPhotoPage(imagePath: imagePath),
          ),
        );
      },
    ),

    GoRoute(
      path: '/about_us',
      name: 'about_us',
      builder: (context, state) => const AboutPage(),
      routes: [
        GoRoute(
          path: 'privacy',
          name: 'privacy_policy',
          builder: (context, state) => ChangeNotifierProvider(
            create: (_) => PrivacyViewModel(),
            child: const PrivacyPolicyPage(),
          ),
        ),
        GoRoute(
          path: 'terms',
          name: 'terms_of_use',
          builder: (context, state) => ChangeNotifierProvider(
            create: (_) => TermsViewModel(),
            child: const TermsOfUsePage(),
          ),
        ),
        GoRoute(
          path: 'licenses',
          name: 'open_source_licenses',
          builder: (context, state) => ChangeNotifierProvider(
            create: (_) => OpenSourceViewModel(),
            child: const OpenSourceLicensesPage(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/faq',
      name: 'faq',
      pageBuilder: (context, state) {
        return MaterialPage(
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
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final currentUserId = Provider.of<String>(context, listen: false);
        final profileRepo = ProfileRepoImpl(localDataSource.db, currentUserId);
        final reviewApp = Review();

        return MaterialPage(
          child: ChangeNotifierProvider(
            create: (_) => SettingsViewModel(profileRepo, reviewApp),
            child: const PluginPage(),
          ),
        );
      },
    ),
  ],
);

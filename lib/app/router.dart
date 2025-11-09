import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/data/repositories/post_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/conversation_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/relation_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/message_repo_impl.dart';
import 'package:locket_clone/app/data/repositories/profile_repo_impl.dart';
import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/review.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/presentation/auth/views/login_page.dart';
import 'package:locket_clone/app/presentation/auth/views/opening_page.dart';
import 'package:locket_clone/app/presentation/auth/views/register_page.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/chat_vm.dart';
import 'package:locket_clone/app/presentation/chat/viewmodels/conversation_vm.dart';
import 'package:locket_clone/app/presentation/chat/views/chat_page.dart';
import 'package:locket_clone/app/presentation/chat/views/conversation_page.dart';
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
import 'package:locket_clone/app/presentation/shared/custom_transitions.dart';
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
        final friendRepo = RelationRepoImpl(localDataSource.db, currentUserId);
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
          type: TransitionType.fade, // hiệu ứng mờ dần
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
        final currentUserId = Provider.of<String>(context, listen: false);
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final conversationRepo = ConversationRepoImpl(
          localDataSource.db,
          currentUserId,
        );
        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.scale, // hiệu ứng phóng to
          transitionDuration: const Duration(milliseconds: 400),
          child: ChangeNotifierProvider(
            create: (_) => ChatViewModel(conversationRepo)..load(),
            child: const ChatPage(),
          ),
        );
      },
    ),
    GoRoute(
      path: '/conversation/:partnerId',
      name: 'conversation',
      pageBuilder: (context, state) {
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final currentUserId = Provider.of<String>(context, listen: false);
        final friendRepo = RelationRepoImpl(localDataSource.db, currentUserId);
        final messageRepo = MessageRepoImpl(localDataSource.db, currentUserId);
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
                ConversationViewModel(friendRepo, messageRepo, partnerId)
                  ..load(),
            child: const ConversationPage(),
          ),
        );
      },
    ),

    //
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
        return buildPageWithTransition(
          context: context,
          state: state,
          type: TransitionType.slide, // Sử dụng hiệu ứng mặc định
          transitionDuration: const Duration(milliseconds: 500),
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
            // hiệu ứng slide từ phải sang trái
            return buildPageWithTransition(
              context: context,
              state: state,
              type: TransitionType.slide,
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
            // hiệu ứng phóng to
            return buildPageWithTransition(
              context: context,
              state: state,
              type: TransitionType.scale,
              transitionDuration: const Duration(milliseconds: 500),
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
            return buildPageWithTransition(
              context: context,
              state: state,
              type: TransitionType.scale, // hiệu ứng phóng to
              transitionDuration: const Duration(milliseconds: 500),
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
            // hiệu ứng slide từ phải qua trái
            return buildPageWithTransition(
              context: context,
              state: state,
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
        final friendRepo = RelationRepoImpl(localDataSource.db, currentUserId);
        // hiệu ứng từ phải qua trái
        return buildPageWithTransition(
          context: context,
          state: state,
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
        // hiệu ứng từ phải qua trái
        return buildPageWithTransition(
          context: context,
          state: state,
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
        final localDataSource = Provider.of<LocalDataSource>(
          context,
          listen: false,
        );
        final currentUserId = Provider.of<String>(context, listen: false);
        final profileRepo = ProfileRepoImpl(localDataSource.db, currentUserId);
        final reviewApp = Review();
        // hieu ung mac dinh
        return buildPageWithTransition(
          context: context,
          state: state,
          child: ChangeNotifierProvider(
            create: (_) => SettingsViewModel(profileRepo, reviewApp),
            child: const PluginPage(),
          ),
        );
      },
    ),
  ],
);

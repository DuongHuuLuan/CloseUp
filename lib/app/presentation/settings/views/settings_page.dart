import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/manager.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/danger_zone.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/general_setting.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/profile_header.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/static.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<SettingsViewModel>();

    return Selector<SettingsViewModel, List<dynamic>>(
      selector: (context, vm) => [vm.isLoading, vm.profile],

      builder: (context, data, child) {
        final bool isLoading = data[0];
        final profile = data[1]; // profile sẽ là null sau khi xóa tài khoản

        if (isLoading) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (profile == null) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.goNamed('home');
                  }
                },
                icon: const Icon(Icons.arrow_back),
              ),
              actions: [
                Consumer<AppManager>(
                  builder: (context, manager, _) {
                    final isDark = manager.themeMode == ThemeMode.dark;
                    return IconButton(
                      onPressed: () {
                        manager.toggleThemeMode();
                      },
                      icon: Icon(
                        isDark
                            ? Icons.wb_sunny_outlined
                            : Icons.nightlight_round,
                      ),
                    );
                  },
                ),
              ],
              elevation: 0,
            ),

            body: Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Column(
                  children: [
                    Text(
                      'Thông tin tài khoản không khả dụng. Vui lòng thử đăng nhập lại.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        context.go('/opening');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 2,

                        backgroundColor: AppThemes.colors(context).primary,
                      ),
                      child: Text(
                        'Đăng nhập',
                        style: AppFonts.style.bodyLarge.normal(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        //thoát khỏi điều kiện if profile != null
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.goNamed('home');
                }
              },
              icon: const Icon(Icons.arrow_back),
            ),
            actions: [
              Consumer<AppManager>(
                builder: (context, manager, _) {
                  final isDark = manager.themeMode == ThemeMode.dark;
                  return IconButton(
                    onPressed: () {
                      manager.toggleThemeMode();
                    },
                    icon: Icon(
                      isDark ? Icons.wb_sunny_outlined : Icons.nightlight_round,
                    ),
                  );
                },
              ),
            ],
            elevation: 0,
          ),
          body: ListView(
            children: [
              if (vm.isLoading) const LinearProgressIndicator(),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: ProfileHeader(),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    // GoldSubscriptionButton(),
                    // SizedBox(height: 10),
                    InviteFriendsSection(),

                    GeneralSetting(),
                    SupportSettingsSection(),
                    PrivateSettingsSection(),
                    AboutSettingsSection(),
                    DangerZoneSection(),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

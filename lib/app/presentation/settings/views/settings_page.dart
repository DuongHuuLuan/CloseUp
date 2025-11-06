import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/danger_zone.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/general_setting.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/profile_header.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/static.dart';
// import 'package:locket_clone/app/presentation/settings/views/widgets/utility_setting.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<SettingsViewModel, bool>(
      selector: (context, vm) => vm.isLoading,
      builder: (context, isLoading, child) {
        if (isLoading) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final vm = context.read<SettingsViewModel>();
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
          ),
          body: ListView(
            children: [
              if (vm.isUpdating) const LinearProgressIndicator(),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: ProfileHeader(),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const GoldSubscriptionButton(),
                      const SizedBox(height: 10),
                      const InviteFriendsSection(),
                      // const UtilitySetting(),
                      const GeneralSetting(),
                      const SupportSettingsSection(),
                      const AboutSettingsSection(),
                      const DangerZoneSection(),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

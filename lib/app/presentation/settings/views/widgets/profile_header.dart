// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/helpers/edit_photo_options.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<SettingsViewModel, Profile?>(
      selector: (context, vm) => vm.profile,
      builder: (context, profile, child) => Center(
        child: Column(
          children: [
            CustomAvatar(
              name: getFullName(profile?.firstName, profile?.lastName),
              diameter: 120,
              statusThick: 4,
              imageUrl: profile?.avatarUrl,
              activated: profile?.avatarUrl != null,
            ),
            const SizedBox(height: 4),
            Text(
              getFullName(profile?.firstName, profile?.lastName),
              style: AppFonts.style.headline.normal(context),
            ),
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(50, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                alignment: Alignment.center,
              ),
              onPressed: () async {
                await showEditPhotoOptions(context);
                final vm = Provider.of<SettingsViewModel>(
                  context,
                  listen: false,
                );
                await vm.refreshProfile();
              },
              child: Text(
                'Chỉnh ảnh',
                style: AppFonts.style.titleSmall.primary(context),
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

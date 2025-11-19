import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:provider/provider.dart';

class BlockedPage extends StatelessWidget {
  const BlockedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tài khoản bị chặn',
          style: AppFonts.style.headlineLarge.normal(context).bold(),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Selector<SettingsViewModel, List<RelationItem>>(
        selector: (_, vm) => vm.blockedUsers,
        builder: (context, blockedList, child) {
          return blockedList.isEmpty
              ? const Center(child: Text('Không có tài khoản bị chặn'))
              : ListView.builder(
                  itemCount: blockedList.length,
                  itemBuilder: (context, index) {
                    final blockedItem = blockedList[index];
                    return ListTile(
                      leading: CustomAvatar(
                        context: context,
                        name: getFullName(
                          blockedItem.profile.firstName,
                          blockedItem.profile.lastName,
                        ),
                        imageUrl: blockedItem.profile.avatarUrl,
                        activated: false,
                      ),
                      title: Text(
                        getFullName(
                          blockedItem.profile.firstName,
                          blockedItem.profile.lastName,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        blockedItem.profile.username,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          Provider.of<SettingsViewModel>(
                            context,
                            listen: false,
                          ).unblockUser(blockedItem.relation);
                        },
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}

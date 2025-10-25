import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';

final List<String> users = ['An', 'Bình', 'Chi', 'Dũng', 'Hà'];

class FriendPage extends StatelessWidget {
  const FriendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: NotificationListener<OverscrollNotification>(
          onNotification: (overscroll) {
            if (overscroll.overscroll < 0) {
              context.pop();
              return true;
            }
            return false;
          },
          child: Column(
            children: [
              const SizedBox(height: 15),
              const Text(
                'Your Friends',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              const Text('x out of 20 friends added'),

              const SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: const Text(
                    'Find friends from other apps',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),

              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        CustomButton(
                          icon: Icons.chat,
                          btnWidth: 60,
                          btnHeight: 60,
                          radius: 30,
                          iconSize: 30,
                          onPressed: () {},
                        ),
                        const Text('Messenger'),
                      ],
                    ),

                    Column(
                      children: [
                        CustomButton(
                          icon: Icons.sms,
                          btnWidth: 60,
                          btnHeight: 60,
                          radius: 30,
                          iconSize: 30,
                          onPressed: () {},
                        ),
                        const Text('Zalo'),
                      ],
                    ),

                    Column(
                      children: [
                        CustomButton(
                          icon: Icons.camera_alt,
                          btnWidth: 60,
                          btnHeight: 60,
                          radius: 30,
                          iconSize: 30,
                          onPressed: () {},
                        ),
                        const Text('Instagram'),
                      ],
                    ),

                    Column(
                      children: [
                        CustomButton(
                          icon: Icons.more_horiz,
                          btnWidth: 60,
                          btnHeight: 60,
                          radius: 30,
                          iconSize: 30,
                          onPressed: () {},
                        ),
                        const Text('Others'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: const Text(
                    'Your Friends',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(child: Text(users[index][0])),
                      title: Text(users[index]),
                      subtitle: Text('Người bạn số ${index + 1}'),
                      onTap: () {
                        //ignore: avoid_print
                        print('Bạn chọn ${users[index]}');
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

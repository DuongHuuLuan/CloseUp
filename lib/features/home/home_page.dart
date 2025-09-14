import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/shared/styles/colors.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_photo_card.dart';
import '../../shared/widgets/custom_search.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomButton(
              btnHeight: 40,
              btnWidth: 40,
              radius: 20,
              icon: Icons.person,
              iconSize: 24,
              onPressed: () {
                context.push('/setting');
              },
            ),
            CustomButton(
              btnHeight: 40,
              btnWidth: 120,
              radius: 20,
              label: "x Friends",
              icon: Icons.child_friendly,
              iconSize: 24,
              onPressed: () {
                context.push('/friend');
              },
            ),
            CustomButton(
              btnHeight: 40,
              btnWidth: 40,
              radius: 20,
              icon: Icons.message,
              iconSize: 24,
              onPressed: () {
                context.push('/chat');
              },
            ),
          ],
        ),
        centerTitle: true,
      ),

      body: PageView(
        scrollDirection: Axis.vertical,
        children: [Home(), Post()],
      ),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomPhotoCard(
            imagePath: 'assets/images/test.png',
            height: 300,
            width: 300,
            borderRadius: 30,
            overlay: CustomButton(
              label: 'Tung tung tung sahurrrr',
              icon: Icons.agriculture,
              btnWidth: 200,
              btnHeight: 30,
              btnColor: AppColors.secondary,
              onPressed: () {},
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                  icon: Icons.flash_on,
                  iconSize: 30,
                  onPressed: () {},
                  btnWidth: 70,
                  btnHeight: 70,
                ),
                CustomButton(
                  icon: Icons.camera_alt,
                  iconSize: 30,
                  onPressed: () {},
                  btnWidth: 70,
                  btnHeight: 70,
                ),
                CustomButton(
                  icon: Icons.flip_camera_android,
                  iconSize: 30,
                  onPressed: () {},
                  btnWidth: 70,
                  btnHeight: 70,
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                label: 'x',
                btnWidth: 30,
                btnHeight: 30,
                onPressed: () {},
              ),
              const SizedBox(width: 7),
              Text('History'),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              context.push('/edit_photo');
            },
            child: Text('Edit photo test'),
          ),
          ElevatedButton(
            onPressed: () {
              context.push('/about_us');
            },
            child: Text('About us test'),
          ),
          ElevatedButton(
            onPressed: () {
              context.push('/faq');
            },
            child: Text('FAQ test'),
          ),
          // ElevatedButton(
          //   onPressed: () => context.push('/opening'),
          //   child: const Text("Đi tới LoginPage và Registerpage"),
          // ),
        ],
      ),
    );
  }
}

class Post extends StatelessWidget {
  const Post({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomPhotoCard(
                    imagePath: 'assets/images/test.png',
                    height: 300,
                    width: 300,
                    borderRadius: 30,
                    overlay: CustomButton(
                      label: 'Bài số $index',
                      icon: Icons.favorite,
                      btnWidth: 200,
                      btnHeight: 30,
                      btnColor: AppColors.secondary,
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomButton(
                        imagePath: 'assets/images/test.png',
                        btnHeight: 30,
                        btnWidth: 30,
                        radius: 30,
                      ),
                      const SizedBox(width: 5),
                      Text('Người đăng $index'),
                    ],
                  ),
                ],
              );
            },
          ),
        ),

        // phần cố định bên dưới
        Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: CustomSearch(hintText: "Send message..."),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30, top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomButton(
                    icon: Icons.flash_on,
                    iconSize: 30,
                    onPressed: () {},
                    btnWidth: 70,
                    btnHeight: 70,
                  ),
                  CustomButton(
                    icon: Icons.camera_alt,
                    iconSize: 30,
                    onPressed: () {},
                    btnWidth: 70,
                    btnHeight: 70,
                  ),
                  CustomButton(
                    icon: Icons.flip_camera_android,
                    iconSize: 30,
                    onPressed: () {},
                    btnWidth: 70,
                    btnHeight: 70,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

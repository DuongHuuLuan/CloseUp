import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final images = List.generate(
      30,
      (i) =>
          "https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg",
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: NotificationListener<OverscrollNotification>(
                onNotification: (overscroll) {
                  if (overscroll.overscroll < 0) {
                    context.pop();
                    return true;
                  }
                  return false;
                },
                child: GridView.builder(
                  padding: const EdgeInsets.all(8),
                  physics:
                      const AlwaysScrollableScrollPhysics(), // bắt buộc phải scroll được
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return CustomPhotoCard(
                      imagePath: images[index],
                      height: 120,
                      width: 120,
                      borderRadius: 12,
                    );
                  },
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(12),
              child: CustomSearch(hintText: "Tìm kiếm ảnh..."),
            ),
          ],
        ),
      ),
    );
  }
}

// ignore_for_file: unnecessary_to_list_in_spreads

import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/models/log.dart';

class LogCard extends StatelessWidget {
  const LogCard({super.key, required this.log});
  final Log log;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Phiên bản ${log.version}',
                  style: AppFonts.style.bodyLarge.normal(context).bold(),
                ),
                Text(
                  log.date,
                  style: AppFonts.style.body
                      .normal(context)
                      .bold()
                      .variant(context),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 0.5),

            Text(
              'Các thay đổi chính:',
              style: AppFonts.style.bodyLarge.normal(context).bold(),
            ),
            const SizedBox(height: 8),

            ...log.changes
                .map(
                  (change) => Padding(
                    padding: const EdgeInsets.only(left: 8, bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 6, right: 8),
                          child: Icon(
                            Icons.fiber_manual_record,
                            size: 6,
                            color: Colors.black,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            change,
                            style: AppFonts.style.body.normal(context).bold(),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}

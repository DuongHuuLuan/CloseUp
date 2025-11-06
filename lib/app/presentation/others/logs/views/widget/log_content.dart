import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/logs/viewmodels/log_vm.dart';
import 'package:locket_clone/app/presentation/others/logs/views/widget/log_card.dart';
import 'package:provider/provider.dart';

class LogContent extends StatelessWidget {
  const LogContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LogsViewModel>(
      builder: (context, vm, child) {
        switch (vm.state) {
          case LogsState.loading:
          case LogsState.initial:
            return const Center(child: CircularProgressIndicator());

          case LogsState.error:
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: AppThemes.colors(context).error,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Lỗi tải dữ liệu: ${vm.errorMessage}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: vm.loadLogs,
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            );
          case LogsState.loaded:
            if (vm.notes.isEmpty) {
              return Center(
                child: Text(
                  'Không có ghi chú cập nhật nào được tìm thấy.',
                  style: AppFonts.style.body.normal(context),
                ),
              );
            }
            return ListView.builder(
              itemCount: vm.notes.length,
              itemBuilder: (context, index) {
                final log = vm.notes[index];
                return LogCard(log: log);
              },
            );
        }
      },
    );
  }
}

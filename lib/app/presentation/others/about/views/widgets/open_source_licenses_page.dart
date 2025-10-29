import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/presentation/others/about/data/licenses.dart';
import 'package:locket_clone/app/presentation/others/about/viewmodels/open_source_vm.dart';

class OpenSourceLicensesPage extends StatelessWidget {
  const OpenSourceLicensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<OpenSourceViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Giấy phép mã nguồn mở'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildSearchBar(context, vm),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Scrollbar(
                  controller: vm.scrollController,
                  thumbVisibility: true,
                  child: ListView.builder(
                    controller: vm.scrollController,
                    itemCount: vm.filteredPackages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == vm.filteredPackages.length) {
                        return _buildFooter(context);
                      }
                      final pkg = vm.filteredPackages[index];
                      return _buildPackageCard(context, vm, pkg);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: vm.showBackToTop
          ? FloatingActionButton.small(
              onPressed: vm.scrollToTop,
              child: const Icon(Icons.arrow_upward),
            )
          : null,
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.95),
            Theme.of(context).colorScheme.primary.withOpacity(0.7),
          ],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white.withOpacity(0.12),
            child: const Icon(Icons.code, size: 26),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'GIẤY PHÉP MÃ NGUỒN MỞ',
                  style: AppFonts.style.headline.normal(context),
                ),
                const SizedBox(height: 4),
                Text(
                  'Danh sách thư viện và giấy phép sử dụng',
                  style: AppFonts.style.bodySmall.variant(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, OpenSourceViewModel vm) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm kiếm thư viện hoặc giấy phép...',
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: vm.search,
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Sao chép email hỗ trợ',
            onPressed: () => vm.copySupportEmail(context),
            icon: const Icon(Icons.copy_all_outlined),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageCard(
    BuildContext context,
    OpenSourceViewModel vm,
    PackageLicense pkg,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(pkg.name, style: AppFonts.style.titleLarge),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    pkg.license,
                    style: AppFonts.style.bodySmall.variant(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              pkg.description,
              style: AppFonts.style.bodyLarge.normal(context),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () => vm.copyPackage(context, pkg),
                  icon: const Icon(Icons.copy_outlined),
                  label: const Text('Sao chép'),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => vm.openUrl(context, pkg.url),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Xem license'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Text(
          '© 2025 Locket Clone. Mã nguồn mở là nền tảng để phát triển.',
          style: AppFonts.style.bodySmall.variant(context),
        ),
      ),
    );
  }
}

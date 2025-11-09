class LicensesData {
  static const String supportEmail = 'support@gmail.com';

  static final List<PackageLicense> packages = [
    PackageLicense(
      name: 'Flutter',
      license: 'BSD 3-Clause License',
      description:
          'Flutter là bộ công cụ giao diện người dùng mã nguồn mở do Google phát triển, cho phép xây dựng ứng dụng đa nền tảng từ một cơ sở mã duy nhất.',
      url: 'https://flutter.dev',
    ),
    PackageLicense(
      name: 'Provider',
      license: 'MIT License',
      description:
          'Provider là thư viện quản lý trạng thái được khuyến nghị cho Flutter, giúp chia sẻ dữ liệu giữa các widget một cách đơn giản và hiệu quả.',
      url: 'https://pub.dev/packages/provider/license',
    ),
    // Thêm các thư viện khác ở đây
  ];
}

class PackageLicense {
  final String name;
  final String license;
  final String description;
  final String url;

  const PackageLicense({
    required this.name,
    required this.license,
    required this.description,
    required this.url,
  });
}

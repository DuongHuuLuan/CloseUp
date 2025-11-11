import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

Future<String> cacheImageAndGetPath(String imageUrl) async {
  if (imageUrl.isEmpty || imageUrl.startsWith('file://')) {
    // If it's already a local file path or empty, no need to cache
    print(
      '[DEBUG] ImageCacheHelper: Not caching, already local or empty: $imageUrl',
    );
    return imageUrl;
  }

  try {
    // Use SHA256 hash of the URL as the filename to ensure uniqueness and validity
    final String fileName = sha256.convert(utf8.encode(imageUrl)).toString();

    final Directory appCacheDir = await getTemporaryDirectory();
    final String filePath =
        '${appCacheDir.path}/$fileName.png'; // Assuming PNG for simplicity

    final File file = File(filePath);

    // Check if the file already exists in cache
    if (await file.exists()) {
      print('[DEBUG] ImageCacheHelper: Found in cache: $filePath');
      return filePath;
    }

    // Download the image
    final http.Response response = await http.get(Uri.parse(imageUrl));

    if (response.statusCode == 200) {
      final contentType = response.headers['content-type'] ?? '';
      if (contentType.startsWith('image/')) {
        await file.writeAsBytes(response.bodyBytes);
        print('[DEBUG] ImageCacheHelper: Downloaded and cached: $filePath');
        return filePath;
      } else {
        print(
          '[WARNING] ImageCacheHelper: Downloaded $imageUrl but content-type is not image: $contentType',
        );
        return imageUrl; // Not an image, return original URL
      }
    } else {
      // If download fails, return the original URL
      print(
        '[DEBUG] ImageCacheHelper: Failed to download $imageUrl, status: ${response.statusCode}',
      );
      return imageUrl;
    }
  } catch (e) {
    // Log the error and return the original URL in case of any exception
    print('[ERROR] ImageCacheHelper: Error caching image $imageUrl: $e');
    return imageUrl;
  }
}

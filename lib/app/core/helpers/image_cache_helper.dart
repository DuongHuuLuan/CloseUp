// ignore_for_file: depend_on_referenced_packages

import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

Future<String> cacheImageAndGetPath(String imageUrl) async {
  if (imageUrl.isEmpty || imageUrl.startsWith('file://')) {
    return imageUrl;
  }

  try {
    final String fileName = sha256.convert(utf8.encode(imageUrl)).toString();

    final Directory appCacheDir = await getTemporaryDirectory();
    final String filePath = '${appCacheDir.path}/$fileName.png';

    final File file = File(filePath);

    if (await file.exists()) {
      return filePath;
    }

    final http.Response response = await http.get(Uri.parse(imageUrl));

    if (response.statusCode == 200) {
      final contentType = response.headers['content-type'] ?? '';
      if (contentType.startsWith('image/')) {
        await file.writeAsBytes(response.bodyBytes);

        return filePath;
      } else {
        return imageUrl;
      }
    } else {
      return imageUrl;
    }
  } catch (e) {
    return imageUrl;
  }
}

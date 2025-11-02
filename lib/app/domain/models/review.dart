import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Review {
  final bool isAppPublished = true;

  static const String _androidAppId = 'com.locket.Locket';
  static const String _iosAppId = '';

  Future<bool> openStoreReview(TargetPlatform platform) async {
    if (!isAppPublished) {
      // Trả về false nếu chưa public để ViewModel hiển thị thông báo
      return false;
    }

    final Uri url;

    if (platform == TargetPlatform.android) {
      url = Uri.parse('market://details?id=$_androidAppId');
    } else if (platform == TargetPlatform.iOS) {
      url = Uri.parse('https://apps.apple.com/app/id$_iosAppId');
    } else {
      return false;
    }

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
      return true;
    } else {
      return false;
    }
  }
}

import 'package:pocketbase/pocketbase.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PocketConnection {
  static Future<PocketBase> open(String baseUrl) async {
    final prefs = await SharedPreferences.getInstance();

    final store = AsyncAuthStore(
      save: (String data) async => prefs.setString('pb_auth', data),
      initial: prefs.getString('pb_auth'),
      clear: () async => prefs.remove('pb_auth'),
    );
    return PocketBase(baseUrl, authStore: store);
  }

  static void close(PocketBase? pb) {
    pb?.close();
  }
}

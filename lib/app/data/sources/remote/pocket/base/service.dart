import 'package:pocketbase/pocketbase.dart';

abstract class PocketService {
  final PocketBase pb;

  PocketService(this.pb);

  final String users = 'users';
  final String profiles = 'profiles';
  final String relations = 'relations';
  final String posts = 'posts';
  final String shares = 'shares';
  final String messages = 'messages';

  final String searchs = 'searchs';
}

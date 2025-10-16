import 'package:locket_clone/features/home/entities/closeup.dart';

abstract class CloseUpRepository {
  Future<void> upsert(CloseUp closeup);
  Stream<List<CloseUp>> watchFeedOf(String userId);
}

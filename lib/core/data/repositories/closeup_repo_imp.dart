import 'package:locket_clone/core/database/app_database.dart';
import 'package:locket_clone/core/database/daos.dart';
import 'package:locket_clone/features/home/entities/closeup.dart';
import 'package:locket_clone/features/home/repositories/closeup_repo.dart';

class CloseupRepoImp implements CloseUpRepository {
  final CloseupsDao _dao;

  CloseupRepoImp(this._dao);

  @override
  Future<void> upsert(CloseUp closeup) {
    return _dao.upsert(closeup.toCompanion());
  }

  @override
  Stream<List<CloseUp>> watchFeedOf(String userId) {
    return _dao
        .watchFeedOf(userId)
        .map((rows) => rows.map((r) => CloseUp.fromDb(r.$1, r.$2)).toList());
  }
}

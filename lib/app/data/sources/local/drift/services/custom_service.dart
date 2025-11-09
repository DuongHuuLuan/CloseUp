import 'package:drift/drift.dart';
import 'package:locket_clone/app/data/sources/local/drift/base/service.dart';

class DriftCustomService extends DriftService {
  DriftCustomService(super.db);

  Selectable<QueryRow> customSelect(
    String query, {
    List<Variable<Object>> variables = const [],
    Set<ResultSetImplementation<dynamic, dynamic>> readsFrom = const {},
  }) {
    return db.customSelect(query, variables: variables, readsFrom: readsFrom);
  }

  Future<int> customInsert(
    String query, {
    List<Variable<Object>> variables = const [],
    Set<ResultSetImplementation<dynamic, dynamic>>? updates,
  }) {
    return db.customInsert(query, variables: variables, updates: updates);
  }

  Future<int> customUpdate(
    String query, {
    List<Variable<Object>> variables = const [],
    Set<ResultSetImplementation<dynamic, dynamic>>? updates,
    UpdateKind? updateKind,
  }) {
    return db.customUpdate(
      query,
      variables: variables,
      updates: updates,
      updateKind: updateKind,
    );
  }

  Future<List<QueryRow>> customWriteReturning(
    String query, {
    List<Variable<Object>> variables = const [],
    Set<ResultSetImplementation<dynamic, dynamic>>? updates,
    UpdateKind? updateKind,
  }) {
    return db.customWriteReturning(
      query,
      variables: variables,
      updates: updates,
      updateKind: updateKind,
    );
  }

  Future<void> customStatement(String statement, [List<dynamic>? args]) {
    return db.customStatement(statement, args);
  }
}

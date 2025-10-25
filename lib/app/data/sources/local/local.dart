import 'package:locket_clone/app/core/database/driftbase.dart';

class LocalDataSource {
  LocalDataSource._();
  static final LocalDataSource I = LocalDataSource._();
  factory LocalDataSource() => I;

  final DriftBase _db = DriftBase();

  DriftBase get db => _db;
}

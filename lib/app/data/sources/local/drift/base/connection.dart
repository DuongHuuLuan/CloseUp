import 'dart:async';
import 'dart:io';
import 'package:drift/native.dart';
import 'package:locket_clone/app/core/database/driftbase.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DriftConnection {
  static Future<DriftBase> open(String fileName) async {
    final dir = await getApplicationDocumentsDirectory().then(
      (dir) => dir.create(recursive: true),
    );

    final file = File(p.join(dir.path, fileName));
    final queryExecutor = NativeDatabase.createInBackground(file);

    return DriftBase(queryExecutor);
  }

  static void close(DriftBase? db) {
    db?.close();
  }
}
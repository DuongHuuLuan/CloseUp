import 'package:locket_clone/app/data/sources/local/local.dart';
import 'package:locket_clone/app/data/sources/remote/remote.dart';

class DataSource {
  final LocalDataSource local;
  final RemoteDataSource remote;
  DataSource._(this.local, this.remote);

  static DataSource? _instance;
  static DataSource? _backgroundInstance;

  static Future<DataSource> getInstance() async {
    if (_instance != null) return _instance!;

    final local = await LocalDataSource.getInstance();
    final remote = await RemoteDataSource.getInstance();

    _instance ??= DataSource._(local, remote);
    return _instance!;
  }

  static Future<DataSource> getBackgroundInstance() async {
    if (_backgroundInstance != null) return _backgroundInstance!;

    final local = await LocalDataSource.getBackgroundInstance();
    final remote = await RemoteDataSource.getBackgroundInstance();

    _backgroundInstance ??= DataSource._(local, remote);
    return _backgroundInstance!;
  }
}

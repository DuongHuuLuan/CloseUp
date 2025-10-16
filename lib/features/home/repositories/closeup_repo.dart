import 'dart:async';
import 'package:locket_clone/features/home/entities/closeup.dart';

abstract class CloseUpRepository {
  Stream<List<CloseUp>> watchCloseUps();
  Future<List<CloseUp>> getCloseUps();
  void dispose();
}

class MockCloseUpRepository implements CloseUpRepository {
  final _ctrl = StreamController<List<CloseUp>>.broadcast();

  final List<CloseUp> _data = List.generate(
    5,
    (i) => CloseUp(
      id: 'p$i',
      imagePath: 'assets/images/test.png',
      authorName: 'uia  $i',
      caption: 'iaaa $i',
    ),
  );

  MockCloseUpRepository() {
    _ctrl.add(_data);
  }

  @override
  Stream<List<CloseUp>> watchCloseUps() => _ctrl.stream;

  @override
  Future<List<CloseUp>> getCloseUps() async => _data;

  @override
  void dispose() => _ctrl.close();
}

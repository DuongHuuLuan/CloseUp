import 'dart:async';
import 'package:http/http.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PocketBaseService {
  PocketBaseService._();
  static final PocketBaseService I = PocketBaseService._();

  late final PocketBase _pb;
  late final FlutterSecureStorage _secure;
  final _authCtrl = StreamController<bool>.broadcast();

  PocketBase get pb => _pb;
  Stream<bool> get authChanges => _authCtrl.stream;

  // Khởi tạo service 1 lần ở app
  Future<void> init({
    required String baseUrl,
    FlutterSecureStorage? secure,
  }) async {
    _secure = secure ?? const FlutterSecureStorage();

    final store = AsyncAuthStore(
      save: (data) async => _secure.write(key: 'pb_auth', value: data),
      initial: await _secure.read(key: 'pb_auth'),
    );

    _pb = PocketBase(baseUrl, authStore: store);

    // chuyển tiếp sự kiện thay đổi auth ra stream công khai
    _pb.authStore.onChange.listen((_) {
      _authCtrl.add(isAuthenticated);
    });

    // Phát 1 event hiện tại để ai subscribe muộn vẫn nhận được state ban đầu
    _authCtrl.add(isAuthenticated);
  }

  // ---------- Auth helpers ----------

  bool get isAuthenticated =>
      _pb.authStore.isValid && _pb.authStore.record != null;

  String? get userId => _pb.authStore.record?.id;

  // Đăng nhập: lưu session vào secure storage thông qua AsyncAuthStore
  Future<RecordAuth> login({
    required String email,
    required String password,
  }) async {
    final res = await _pb.collection('users').authWithPassword(email, password);
    _authCtrl.add(isAuthenticated);
    return res;
  }

  // Đăng xuất: xoá token + record + persisted session
  Future<void> logout() async {
    _pb.authStore.clear();
    await _secure.delete(key: 'pb_auth');
    _authCtrl.add(false);
  }

  // Thử refresh session nếu còn hợp lệ
  Future<void> refreshIfPossible() async {
    if (_pb.authStore.isValid) {
      try {
        await _pb.collection('users').authRefresh();
        _authCtrl.add(true);
      } catch (_) {}
    }
  }

  // Lấy thông tin user hiện tại
  RecordModel? get currentUserRecord => _pb.authStore.record;

  // Bắt buộc có auth, ném lỗi nếu chưa đăng nhập
  String requireUserId() {
    final id = userId;
    if (id == null || id.isEmpty) {
      throw StateError('Not authenticated');
    }
    return id;
  }

  // ---------- Realtime helpers ----------

  // Đăng ký realtime vào 1 collection
  Future<UnsubscribeFunc> subscribe({
    required String collection,
    String? filter,
    required void Function(RecordSubscriptionEvent e) onEvent,
  }) async {
    return _pb.collection(collection).subscribe(filter ?? '*', onEvent);
  }

  // Huỷ đăng ký realtime khỏi 1 collection
  Future<void> unsubscribe({required String collection}) async {
    await _pb.collection(collection).unsubscribe();
  }

  // ---------- CRUD helpers ----------

  Future<RecordModel> create(
    String collection, {
    Map<String, dynamic> body = const {},
    Map<String, dynamic> query = const {},
    List<MultipartFile> files = const [],
    Map<String, String> headers = const {},
    String? expand,
    String? fields,
  }) => pb
      .collection(collection)
      .create(
        body: body,
        query: query,
        files: files,
        headers: headers,
        expand: expand,
        fields: fields,
      );

  Future<RecordModel> getOne(
    String collection,
    String id, {
    String? expand,
    String? fields,
    Map<String, dynamic> query = const {},
    Map<String, String> headers = const {},
  }) => pb
      .collection(collection)
      .getOne(
        id,
        expand: expand,
        fields: fields,
        query: query,
        headers: headers,
      );

  Future<List<RecordModel>> getList(
    String collection, {
    int batch = 50,
    String? expand,
    String? filter,
    String? sort,
    String? fields,
    Map<String, dynamic> query = const {},
    Map<String, String> headers = const {},
  }) => pb
      .collection(collection)
      .getFullList(
        batch: batch,
        expand: expand,
        filter: filter,
        sort: sort,
        fields: fields,
        query: query,
        headers: headers,
      );

  Future<RecordModel> update(
    String collection,
    String id, {
    Map<String, dynamic> body = const {},
    Map<String, dynamic> query = const {},
    List<MultipartFile> files = const [],
    Map<String, String> headers = const {},
    String? expand,
    String? fields,
  }) => pb
      .collection(collection)
      .update(
        id,
        body: body,
        query: query,
        files: files,
        headers: headers,
        expand: expand,
        fields: fields,
      );

  Future<void> delete(
    String collection,
    String id, {
    Map<String, dynamic> body = const {},
    Map<String, dynamic> query = const {},
    Map<String, String> headers = const {},
  }) => pb
      .collection(collection)
      .delete(id, body: body, query: query, headers: headers);
}

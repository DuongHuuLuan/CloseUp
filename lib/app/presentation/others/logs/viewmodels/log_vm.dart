import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/log.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';

enum LogsState { initial, loading, loaded, error }

class LogsViewModel extends ChangeNotifier {
  final ProfileRepository _repository;
  LogsViewModel(this._repository) {
    loadLogs();
  }

  List<Log> _notes = [];
  LogsState _state = LogsState.initial;
  String _errorMessage = '';

  List<Log> get notes => _notes;
  LogsState get state => _state;
  String get errorMessage => _errorMessage;

  Future<void> loadLogs() async {
    if (_state == LogsState.loading) return;
    _state = LogsState.loading;
    notifyListeners();

    try {
      _notes = await _repository.loadLogs();
      _state = LogsState.loaded;
    } catch (error) {
      _errorMessage = 'Không thể tải lịch sử cập nhật: $error';
      _state = LogsState.error;
      print(_errorMessage);
    }
    notifyListeners();
  }
}

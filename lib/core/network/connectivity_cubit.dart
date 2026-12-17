import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/core/network/connectivity_service.dart';

class ConnectivityCubit extends Cubit<bool> {
  ConnectivityCubit(this._service) : super(true) {
    _init();
  }

  final ConnectivityService _service;
  StreamSubscription<bool>? _sub;

  Future<void> _init() async {
    emit(await _service.isConnected);          // الحالة الأولى
    _sub = _service.onChanged.listen(emit);    // أي تغيير بعدها
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
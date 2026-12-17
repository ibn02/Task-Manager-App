import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/core/security/security_service.dart';
import 'package:task_manager_app/core/security/security_policy.dart';

class SecurityState {
  const SecurityState({
    this.isChecking = true,
    this.isRooted = false,
    this.isVpn = false,
  });

  final bool isChecking;
  final bool isRooted;
  final bool isVpn;

  // الجهاز محجوب حسب قواعد الأمان؟
  bool get isBlocked =>
      (isRooted && SecurityPolicy.blockOnRoot) ||
      (isVpn && SecurityPolicy.blockOnVpn);

  // الفحص خلص والتطبيق مسموح يشتغل
  bool get canUseApp => !isChecking && !isBlocked;

  SecurityState copyWith({bool? isChecking, bool? isRooted, bool? isVpn}) {
    return SecurityState(
      isChecking: isChecking ?? this.isChecking,
      isRooted: isRooted ?? this.isRooted,
      isVpn: isVpn ?? this.isVpn,
    );
  }
}

class SecurityCubit extends Cubit<SecurityState> {
  SecurityCubit(this._service) : super(const SecurityState()) {
    _init();
  }

  final SecurityService _service;
  StreamSubscription<bool>? _sub;

  Future<void> _init() async {
    final rooted = await _service.isRooted();
    final vpn = await _service.isVpnActive();
    emit(SecurityState(isChecking: false, isRooted: rooted, isVpn: vpn));

    // مراقبة الـ VPN باستمرار (يتصل أو يقطع أثناء استخدام التطبيق)
    _sub = _service.onVpnChanged.listen(
      (vpn) => emit(state.copyWith(isVpn: vpn)),
    );
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}

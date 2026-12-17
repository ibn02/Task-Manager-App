import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:safe_device/safe_device.dart';

class SecurityService {
  final _connectivity = Connectivity();

  /// هل الجهاز Root؟ (على أندرويد)
  Future<bool> isRooted() async {
    try {
      return await SafeDevice.isJailBroken;
    } catch (_) {
      return false; // لو فشل الفحص ما نحجب المستخدم بالغلط
    }
  }

  /// هل في VPN نشط الآن؟
  Future<bool> isVpnActive() async {
    final results = await _connectivity.checkConnectivity();
    return results.contains(ConnectivityResult.vpn);
  }

  /// يطلع true/false كل ما حالة الـ VPN تتغير
  Stream<bool> get onVpnChanged => _connectivity.onConnectivityChanged.map(
    (results) => results.contains(ConnectivityResult.vpn),
  );
}

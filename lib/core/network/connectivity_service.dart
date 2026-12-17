import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class ConnectivityService {
  final _checker = InternetConnection();

  /// الحالة الحالية مرة واحدة
  Future<bool> get isConnected => _checker.hasInternetAccess;

  /// stream بيطلع true/false كل ما الاتصال يتغير
  Stream<bool> get onChanged => _checker.onStatusChange.map(
        (status) => status == InternetStatus.connected,
      );
}
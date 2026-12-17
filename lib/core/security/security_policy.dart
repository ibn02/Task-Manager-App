class SecurityPolicy {
  static const bool blockOnRoot = true; // حجب لو الجهاز Root
  static const bool blockOnVpn = false; // false = تحذير فقط، true = حجب
  static const bool redirectToLoginOnVpn = true;
}

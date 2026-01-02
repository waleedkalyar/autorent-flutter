extension Parser on String? {
  String toSafeIntPriceDisplay(String? alterValue) {
    var d = double.tryParse(this ?? alterValue ?? "0");
    return d?.toInt().toString() ?? "0";
  }
  String toSafeIntPriceDisplayOnly() {
    var d = double.tryParse(this  ?? "0");
    return d?.toInt().toString() ?? "0";
  }

  int toSafeInt() {
    var d = int.parse(this  ?? "0");
    return d ;
  }

  double toSafeDouble() {
    var d = double.parse(this  ?? "0");
    return d ;
  }
}
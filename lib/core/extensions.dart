import 'package:intl/intl.dart';

extension extendException on Exception {
  void printStackTrace() {
    print(this);
  }
}

extension CurrencyFormater on String {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  String formatCurrency({String currency = "CFA"}) {
    if (this.isEmpty) return "";
    try {
      return NumberFormat.currency(
              locale: "fr_FR", decimalDigits: 0, symbol: currency)
          .format(int.parse(this));
    } catch (e) {
      return "";
    }
  }

  String formatDateyMMMd() {
    if (this.isEmpty) return "";
    DateFormat f = DateFormat.yMMMd("FR-fr");
    return f.format(DateTime.parse(this));
  }
}

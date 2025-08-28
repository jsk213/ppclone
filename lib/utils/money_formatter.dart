import 'package:intl/intl.dart';

String formatCurrency(double amount) {
  final formatter = NumberFormat.currency(locale: 'fr_FR', symbol: '€');
  return formatter.format(amount);
}

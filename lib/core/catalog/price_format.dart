import 'package:intl/intl.dart';

final _audFormat = NumberFormat.currency(locale: 'en_AU', symbol: r'$');

/// `1200` -> `$12.00` (AUD).
String formatPrice(int priceCents) => _audFormat.format(priceCents / 100);

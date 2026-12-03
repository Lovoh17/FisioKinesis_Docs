import 'package:intl/intl.dart';

/// Formateadores de moneda (Quetzales) y duración.
abstract final class FormatoUtils {
  static final NumberFormat _numero = NumberFormat('#,##0.00', 'en_US');

  static String quetzales(num valor) => 'Q ${_numero.format(valor)}';

  static String duracion(int minutos) {
    if (minutos < 60) return '$minutos min';
    final h = minutos ~/ 60;
    final m = minutos % 60;
    return m == 0 ? '$h h' : '$h h $m min';
  }

  static String soloDigitosTarjeta(String input) =>
      input.replaceAll(RegExp(r'\D'), '');
}

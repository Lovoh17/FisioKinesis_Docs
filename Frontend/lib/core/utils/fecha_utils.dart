import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../config/env.dart';

/// Utilidades de fecha y hora: el backend opera en UTC y la UI muestra America/Guatemala (UTC-6).
abstract final class FechaUtils {
  static bool _tzInitialized = false;
  static tz.Location? _guatemala;

  /// Inicializa la base de zonas horarias una sola vez al arrancar la app.
  static void init() {
    if (_tzInitialized) return;
    tz_data.initializeTimeZones();
    _guatemala = tz.getLocation(Env.timeZone);
    _tzInitialized = true;
  }

  /// Convierte un instante UTC a fecha/hora en America/Guatemala.
  static DateTime aGuatemala(DateTime utc) {
    final asUtc = utc.isUtc ? utc : utc.toUtc();
    if (_guatemala != null) {
      return tz.TZDateTime.from(asUtc, _guatemala!);
    }
    // Guatemala no usa horario de verano (ADR-005): UTC-6 fijo.
    return asUtc.subtract(const Duration(hours: 6));
  }

  /// Convierte una fecha/hora local de Guatemala a UTC para enviarla a la API.
  static DateTime guatemalaAUct(DateTime localGt) {
    if (_guatemala != null) {
      return tz.TZDateTime(
        _guatemala!,
        localGt.year,
        localGt.month,
        localGt.day,
        localGt.hour,
        localGt.minute,
        localGt.second,
      ).toUtc();
    }
    return DateTime.utc(
      localGt.year,
      localGt.month,
      localGt.day,
      localGt.hour,
      localGt.minute,
      localGt.second,
    ).add(const Duration(hours: 6));
  }

  static DateTime? parseUtc(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    return DateTime.tryParse(iso)?.toUtc();
  }

  static String formatHora(DateTime utc) {
    final gt = aGuatemala(utc);
    return DateFormat('HH:mm').format(gt);
  }

  static String formatFecha(DateTime utc) {
    final gt = aGuatemala(utc);
    return DateFormat('dd/MM/yyyy').format(gt);
  }

  static String formatFechaCorta(DateTime localOrGt) {
    return DateFormat('EEE d MMM', 'es').format(localOrGt);
  }

  static String formatFechaLarga(DateTime localOrGt) {
    return DateFormat("EEEE d 'de' MMMM yyyy", 'es').format(localOrGt);
  }

  static String formatFechaHora(DateTime utc) {
    final gt = aGuatemala(utc);
    return DateFormat('dd/MM/yyyy HH:mm').format(gt);
  }

  static String formatYmd(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static DateTime ahoraGuatemala() => aGuatemala(DateTime.now().toUtc());

  static String hoyGuatemalaYmd() => formatYmd(ahoraGuatemala());

  static String toUtcIso(DateTime localGt) =>
      guatemalaAUct(localGt).toIso8601String();
}

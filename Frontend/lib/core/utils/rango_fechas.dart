import 'package:material_ui/material_ui.dart';

/// Elige un rango de fechas con dos calendarios simples (inicio y fin).
///
/// El selector de rango de Material abre como lista desde [firstDate] y en web no
/// salta al mes actual (QA AF-01: había que bajar 23 meses). Cada calendario de
/// aquí abre directamente en el mes de la fecha que se está eligiendo.
Future<DateTimeRange?> elegirRangoFechas(
  BuildContext context, {
  required DateTimeRange inicial,
  DateTime? primera,
  DateTime? ultima,
}) async {
  final first = primera ?? DateTime(2025);
  final last = ultima ?? DateTime(DateTime.now().year + 1, 12, 31);

  final desde = await showDatePicker(
    context: context,
    initialDate: inicial.start,
    firstDate: first,
    lastDate: last,
    helpText: 'Fecha inicial',
    confirmText: 'Siguiente',
  );
  if (desde == null || !context.mounted) return null;

  final hasta = await showDatePicker(
    context: context,
    initialDate: inicial.end.isBefore(desde) ? desde : inicial.end,
    firstDate: desde,
    lastDate: last,
    helpText: 'Fecha final',
    confirmText: 'Aplicar',
  );
  if (hasta == null) return null;
  return DateTimeRange(start: desde, end: hasta);
}

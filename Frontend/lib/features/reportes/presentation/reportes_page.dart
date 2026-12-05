import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/descargas.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/rango_fechas.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/presentation/auth_controller.dart';

/// Consulta de un reporte: tipo + rango de fechas (YYYY-MM-DD).
typedef _Consulta = ({String tipo, String desde, String hasta});

final _reporteProvider = FutureProvider.autoDispose.family<Map<String, dynamic>, _Consulta>((ref, q) {
  return guardApi(() async {
    final res = await ref.watch(dioProvider).get<Map<String, dynamic>>('/reportes/${q.tipo}', queryParameters: {'desde': q.desde, 'hasta': q.hasta});
    return res.data!;
  });
});

/// M11 · Reportes por rango con exportación a Excel (CSV) y PDF (RF-32 a RF-35).
class ReportesPage extends ConsumerStatefulWidget {
  const ReportesPage({super.key});

  @override
  ConsumerState<ReportesPage> createState() => _ReportesPageState();
}

class _ReportesPageState extends ConsumerState<ReportesPage> {
  String _tipo = 'ocupacion';
  late DateTimeRange _rango;

  @override
  void initState() {
    super.initState();
    final hoy = FechaUtils.ahoraGuatemala();
    _rango = DateTimeRange(start: DateTime(hoy.year, hoy.month, 1), end: DateTime(hoy.year, hoy.month, hoy.day));
  }

  static String _dmy(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  _Consulta get _q => (tipo: _tipo, desde: FechaUtils.formatYmd(_rango.start), hasta: FechaUtils.formatYmd(_rango.end));

  Future<void> _elegirRango() async {
    final r = await elegirRangoFechas(context, inicial: _rango);
    if (r != null) setState(() => _rango = r);
  }

  static DateTimeRange _rangoAtajo(String cual) {
    final hoy = FechaUtils.ahoraGuatemala();
    final d = DateTime(hoy.year, hoy.month, hoy.day);
    return switch (cual) {
      'semana' => DateTimeRange(start: d.subtract(Duration(days: d.weekday - 1)), end: d),
      'mesPasado' => DateTimeRange(start: DateTime(d.year, d.month - 1, 1), end: DateTime(d.year, d.month, 0)),
      '30' => DateTimeRange(start: d.subtract(const Duration(days: 29)), end: d),
      _ => DateTimeRange(start: DateTime(d.year, d.month, 1), end: d),
    };
  }

  void _atajo(String cual) => setState(() => _rango = _rangoAtajo(cual));

  /// El atajo que coincide con el rango activo queda marcado (QA D-06 / AD-04).
  bool _esAtajo(String cual) {
    final r = _rangoAtajo(cual);
    return DateUtils.isSameDay(r.start, _rango.start) && DateUtils.isSameDay(r.end, _rango.end);
  }

  @override
  Widget build(BuildContext context) {
    final esAdmin = ref.watch(authControllerProvider).usuario?.esAdmin ?? false;
    final async = ref.watch(_reporteProvider(_q));
    final tt = Theme.of(context).textTheme;
    final tipos = [
      ('ocupacion', 'Ocupación', Icons.donut_large_rounded),
      ('inasistencias', 'Inasistencias', Icons.person_off_outlined),
      if (esAdmin) ('ingresos', 'Ingresos', Icons.payments_outlined),
    ];

    return PageBody(
      maxWidth: 1240,
      children: [
        PageHeader(
          titulo: 'Reportes',
          subtitulo: 'Del ${_dmy(_rango.start)} al ${_dmy(_rango.end)}',
          acciones: [
            OutlinedButton.icon(
              onPressed: () => abrirDescarga(context, ref.read(dioProvider), '/reportes/$_tipo/enlace',
                  query: {'desde': _q.desde, 'hasta': _q.hasta, 'formato': 'csv'}),
              icon: const Icon(Icons.table_view_outlined, size: 18),
              label: const Text('Excel'),
            ),
            FilledButton.icon(
              onPressed: () => abrirDescarga(context, ref.read(dioProvider), '/reportes/$_tipo/enlace',
                  query: {'desde': _q.desde, 'hasta': _q.hasta, 'formato': 'pdf'}),
              icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
              label: const Text('PDF'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SegmentedButton<String>(
              segments: [for (final (v, l, i) in tipos) ButtonSegment(value: v, label: Text(l), icon: Icon(i, size: 18))],
              selected: {_tipo},
              onSelectionChanged: (s) => setState(() => _tipo = s.first),
            ),
            OutlinedButton.icon(onPressed: _elegirRango, icon: const Icon(Icons.date_range_outlined, size: 18), label: const Text('Rango')),
            for (final (k, l) in const [('mes', 'Este mes'), ('semana', 'Esta semana'), ('30', 'Últimos 30 días'), ('mesPasado', 'Mes pasado')])
              ChoiceChip(label: Text(l), selected: _esAtajo(k), onSelected: (_) => _atajo(k)),
          ],
        ),
        const SizedBox(height: 20),
        async.when(
          loading: () => const Padding(padding: EdgeInsets.all(40), child: LoadingView(mensaje: 'Generando reporte…')),
          error: (e, _) => ErrorView(error: e is ApiException ? e : e.toString(), onRetry: () => ref.invalidate(_reporteProvider(_q))),
          data: (r) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(builder: (_, c) {
                final res = (r['resumen'] as List).cast<Map<String, dynamic>>();
                final cols = c.maxWidth >= 900 ? res.length : 2;
                return GridView.count(
                  crossAxisCount: cols,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: ((c.maxWidth - 12 * (cols - 1)) / cols) / 92,
                  children: [
                    for (final (i, s) in res.indexed)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(s['etiqueta'] as String, style: tt.labelMedium?.copyWith(color: Marca.gris)),
                              const SizedBox(height: 6),
                              Text('${s['valor']}', style: tt.titleLarge?.copyWith(color: i == 0 ? Marca.azul : Marca.tinta, fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              }),
              for (final t in (r['tablas'] as List).cast<Map<String, dynamic>>()) ...[
                const SizedBox(height: 16),
                _TablaReporte(tabla: t),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _TablaReporte extends StatelessWidget {
  const _TablaReporte({required this.tabla});

  final Map<String, dynamic> tabla;

  @override
  Widget build(BuildContext context) {
    final cols = (tabla['columnas'] as List).cast<String>();
    final formatos = ((tabla['formatos'] as List?) ?? const []).cast<String>();
    bool esNumero(int i) => i > 0 && i < formatos.length && formatos[i] != 'texto';
    final filas = (tabla['filas'] as List).cast<List>();
    final tt = Theme.of(context).textTheme;

    return SectionCard(
      titulo: tabla['titulo'] as String,
      child: filas.isEmpty
          ? Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text('Sin datos en el rango.', style: tt.bodySmall))
          : LayoutBuilder(
              builder: (_, c) => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: c.maxWidth),
                  child: DataTable(
                    headingRowHeight: 40,
                    dataRowMinHeight: 40,
                    dataRowMaxHeight: 48,
                    horizontalMargin: 8,
                    columns: [
                      for (final (i, col) in cols.indexed) DataColumn(label: Text(col), numeric: esNumero(i)),
                    ],
                    rows: [
                      for (final f in filas)
                        DataRow(cells: [
                          for (final (i, v) in f.indexed)
                            DataCell(Text(
                              // la API ya manda el texto formateado: 5, 8.25 h, 30.6 %, Q 1,234.00
                              '$v',
                              style: i == 0 ? tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600) : tt.bodyMedium,
                            )),
                        ]),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

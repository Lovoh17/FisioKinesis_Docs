import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/rango_fechas.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';

typedef _Filtro = ({String? entidad, String? accion, int? usuarioId, String? desde, String? hasta, int pagina});

final _auditoriaProvider = FutureProvider.autoDispose.family<Map<String, dynamic>, _Filtro>((ref, f) {
  return guardApi(() async {
    final res = await ref.watch(dioProvider).get<Map<String, dynamic>>('/auditoria', queryParameters: {
      'entidad': ?f.entidad,
      'accion': ?f.accion,
      'usuarioId': ?f.usuarioId,
      'desde': ?f.desde,
      'hasta': ?f.hasta,
      'pagina': f.pagina,
    });
    return res.data!;
  });
});

/// RF-36 · Bitácora de auditoría (solo administración).
class AuditoriaPage extends ConsumerStatefulWidget {
  const AuditoriaPage({super.key});

  @override
  ConsumerState<AuditoriaPage> createState() => _AuditoriaPageState();
}

class _AuditoriaPageState extends ConsumerState<AuditoriaPage> {
  String? _entidad;
  String? _accion;
  int? _usuarioId;
  DateTimeRange? _rango;
  int _pagina = 1;

  static String _dmy(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  Future<void> _elegirRango() async {
    final hoy = FechaUtils.ahoraGuatemala();
    final d = DateTime(hoy.year, hoy.month, hoy.day);
    final r = await elegirRangoFechas(context, inicial: _rango ?? DateTimeRange(start: d.subtract(const Duration(days: 6)), end: d));
    if (r != null) {
      setState(() {
        _rango = r;
        _pagina = 1;
      });
    }
  }

  static const _acciones = {
    'CREATE': ('Creó', Icons.add_circle_outline, Marca.exito),
    'UPDATE': ('Modificó', Icons.edit_outlined, Marca.azul),
    'DELETE': ('Eliminó', Icons.delete_outline, Marca.error),
    'READ': ('Consultó', Icons.visibility_outlined, Marca.gris),
    'LOGIN': ('Inició sesión', Icons.login_rounded, Marca.limaProfundo),
    'LOGIN_FAIL': ('Intento fallido', Icons.gpp_maybe_outlined, Marca.aviso),
    'LOGOUT': ('Cerró sesión', Icons.logout_rounded, Marca.gris),
  };

  @override
  Widget build(BuildContext context) {
    final f = (
      entidad: _entidad,
      accion: _accion,
      usuarioId: _usuarioId,
      desde: _rango == null ? null : FechaUtils.formatYmd(_rango!.start),
      hasta: _rango == null ? null : FechaUtils.formatYmd(_rango!.end),
      pagina: _pagina,
    );
    final async = ref.watch(_auditoriaProvider(f));
    final tt = Theme.of(context).textTheme;

    return PageBody(
      children: [
        const PageHeader(titulo: 'Auditoría', subtitulo: 'Quién creó, cambió o consultó información y cuándo.'),
        const SizedBox(height: 18),
        Wrap(spacing: 10, runSpacing: 10, children: [
          SizedBox(
            width: 220,
            child: DropdownButtonFormField<String?>(
              initialValue: _entidad,
              decoration: const InputDecoration(labelText: 'Registro'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Todos')),
                for (final e in ((async.value?['entidades'] as List?) ?? const []).cast<Map<String, dynamic>>())
                  DropdownMenuItem(value: e['valor'] as String, child: Text(e['nombre'] as String)),
              ],
              onChanged: (v) => setState(() {
                _entidad = v;
                _pagina = 1;
              }),
            ),
          ),
          SizedBox(
            width: 220,
            child: DropdownButtonFormField<String?>(
              initialValue: _accion,
              decoration: const InputDecoration(labelText: 'Acción'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Todas')),
                for (final e in _acciones.entries) DropdownMenuItem(value: e.key, child: Text(e.value.$1)),
              ],
              onChanged: (v) => setState(() {
                _accion = v;
                _pagina = 1;
              }),
            ),
          ),
          SizedBox(
            width: 240,
            child: DropdownButtonFormField<int?>(
              initialValue: _usuarioId,
              decoration: const InputDecoration(labelText: 'Usuario'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Todos')),
                for (final u in ((async.value?['usuarios'] as List?) ?? const []).cast<Map<String, dynamic>>())
                  DropdownMenuItem(value: (u['id'] as num).toInt(), child: Text(u['nombre'] as String, overflow: TextOverflow.ellipsis)),
              ],
              onChanged: (v) => setState(() {
                _usuarioId = v;
                _pagina = 1;
              }),
            ),
          ),
          OutlinedButton.icon(
            onPressed: _elegirRango,
            icon: const Icon(Icons.date_range_outlined, size: 18),
            label: Text(_rango == null ? 'Cualquier fecha' : '${_dmy(_rango!.start)} – ${_dmy(_rango!.end)}'),
          ),
          if (_rango != null || _usuarioId != null || _entidad != null || _accion != null)
            TextButton.icon(
              onPressed: () => setState(() {
                _rango = null;
                _usuarioId = null;
                _entidad = null;
                _accion = null;
                _pagina = 1;
              }),
              icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
              label: const Text('Quitar filtros'),
            ),
        ]),
        const SizedBox(height: 16),
        async.when(
          loading: () => const Padding(padding: EdgeInsets.all(40), child: LoadingView()),
          error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(_auditoriaProvider(f))),
          data: (d) {
            final filas = (d['data'] as List).cast<Map<String, dynamic>>();
            final meta = d['meta'] as Map<String, dynamic>;
            final total = (meta['total'] as num).toInt();
            final paginas = (total / (meta['porPagina'] as num)).ceil().clamp(1, 9999);
            if (filas.isEmpty) return const EmptyState(titulo: 'Sin registros con esos filtros', icono: Icons.manage_search_rounded);
            return Card(
              child: Column(
                children: [
                  for (final (i, a) in filas.indexed) ...[
                    if (i > 0) const Divider(),
                    ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                      leading: Icon(_acciones[a['accion']]?.$2 ?? Icons.info_outline, color: _acciones[a['accion']]?.$3 ?? Marca.gris, size: 20),
                      title: Text('${a['usuario']} · ${_acciones[a['accion']]?.$1 ?? a['accion']} ${(a['entidadNombre'] ?? a['entidad']).toString().toLowerCase()}${a['registro'] != null ? ': ${a['registro']}' : (a['entidadId'] != null ? ' #${a['entidadId']}' : '')}',
                          style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                      subtitle: Text('${FechaUtils.formatFechaHora(FechaUtils.parseUtc(a['fecha'] as String)!)}${a['ip'] != null ? ' · IP ${a['ip']}' : ''}',
                          style: tt.bodySmall),
                      childrenPadding: const EdgeInsets.fromLTRB(52, 0, 16, 14),
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (a['antes'] != null) _Json(titulo: 'Antes', datos: a['antes']),
                        if (a['despues'] != null) _Json(titulo: 'Después', datos: a['despues']),
                        if (a['antes'] == null && a['despues'] == null) Text('Sin detalle.', style: tt.bodySmall),
                      ],
                    ),
                  ],
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(children: [
                      Text('$total registros', style: tt.bodySmall),
                      const Spacer(),
                      IconButton(onPressed: _pagina > 1 ? () => setState(() => _pagina--) : null, icon: const Icon(Icons.chevron_left)),
                      Text('$_pagina / $paginas'),
                      IconButton(onPressed: _pagina < paginas ? () => setState(() => _pagina++) : null, icon: const Icon(Icons.chevron_right)),
                    ]),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Json extends StatelessWidget {
  const _Json({required this.titulo, required this.datos});

  final String titulo;
  final dynamic datos;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(titulo, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Marca.gris)),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Marca.fondo, borderRadius: BorderRadius.circular(8), border: Border.all(color: Marca.borde)),
          child: SelectableText(const JsonEncoder.withIndent('  ').convert(datos), style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
        ),
      ]),
    );
  }
}

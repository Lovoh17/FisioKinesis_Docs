import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/estado_cita_style.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/estado_cita_badge.dart';
import '../../../core/widgets/loading_view.dart';
import '../../citas/domain/cita.dart';
import '../data/agenda_repository.dart';
import '../domain/calendario_data.dart';
import '../../../core/utils/etiquetas.dart';
import 'agenda_grilla.dart';

/// P02 · Agenda de la clínica (día / semana, columnas por fisioterapeuta).
class AgendaPage extends ConsumerStatefulWidget {
  const AgendaPage({super.key});

  @override
  ConsumerState<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends ConsumerState<AgendaPage> {
  DateTime _fechaBase = FechaUtils.ahoraGuatemala();
  bool _vistaSemana = false;
  int? _fisioFiltro;

  String get _desde => FechaUtils.formatYmd(_fechaBase);
  String get _hasta => FechaUtils.formatYmd(
        _vistaSemana ? _fechaBase.add(const Duration(days: 6)) : _fechaBase,
      );

  AgendaQuery get _query => AgendaQuery(
        desde: _desde,
        hasta: _hasta,
        fisioterapeutaId: _fisioFiltro,
      );

  void _moverDias(int delta) {
    setState(() {
      _fechaBase = _fechaBase.add(Duration(days: delta));
    });
  }

  @override
  Widget build(BuildContext context) {
    final calAsync = ref.watch(calendarioProvider(_query));

    return Column(
      children: [
        Material(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () => _moverDias(_vistaSemana ? -7 : -1),
                      icon: const Icon(Icons.chevron_left),
                    ),
                    OutlinedButton(
                      onPressed: () => setState(
                        () => _fechaBase = FechaUtils.ahoraGuatemala(),
                      ),
                      child: const Text('Hoy'),
                    ),
                    IconButton(
                      onPressed: () => _moverDias(_vistaSemana ? 7 : 1),
                      icon: const Icon(Icons.chevron_right),
                    ),
                    Text(
                      _vistaSemana
                          ? '${FechaUtils.formatFechaCorta(_fechaBase)} – ${FechaUtils.formatFechaCorta(_fechaBase.add(const Duration(days: 6)))}'
                          : FechaUtils.formatFechaLarga(_fechaBase),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('Día')),
                        ButtonSegment(value: true, label: Text('Semana')),
                      ],
                      selected: {_vistaSemana},
                      onSelectionChanged: (s) =>
                          setState(() => _vistaSemana = s.first),
                    ),
                    if (calAsync.hasValue)
                      DropdownButton<int?>(
                        value: _fisioFiltro,
                        hint: const Text('Todos los fisios'),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Todos los fisios'),
                          ),
                          for (final f in calAsync.value!.fisioterapeutas)
                            DropdownMenuItem<int?>(
                              value: f.id,
                              child: Text(f.nombre),
                            ),
                        ],
                        onChanged: (v) => setState(() => _fisioFiltro = v),
                      ),
                    FilledButton.icon(
                      onPressed: () => context.go('/citas/nueva'),
                      icon: const Icon(Icons.add),
                      label: const Text('Nueva cita'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: calAsync.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(
              error: e,
              onRetry: () => ref.invalidate(calendarioProvider(_query)),
            ),
            data: (cal) {
              if (cal.fisioterapeutas.isEmpty) {
                return const EmptyState(
                  titulo: 'No hay fisioterapeutas activos',
                );
              }
              return _vistaSemana
                  ? _SemanaView(cal: cal)
                  : AgendaGrillaDia(cal: cal, fecha: _fechaBase);
            },
          ),
        ),
      ],
    );
  }
}

class _SemanaView extends StatelessWidget {
  const _SemanaView({required this.cal});

  final CalendarioData cal;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: cal.dias.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final dia = cal.dias[i];
        final citasDia = cal.citas.where((c) {
          final utc = FechaUtils.parseUtc(c.inicio);
          if (utc == null) return false;
          return FechaUtils.formatYmd(FechaUtils.aGuatemala(utc)) == dia.fecha;
        }).toList();

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      FechaUtils.formatFechaLarga(DateTime.parse(dia.fecha)),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(width: 10),
                    if (dia.feriado != null)
                      Chip(
                        backgroundColor: Colors.red.withValues(alpha: 0.12),
                        label: Text('Feriado: ${dia.feriado!.nombre}'),
                      ),
                    const Spacer(),
                    Text('${citasDia.length} citas'),
                  ],
                ),
                const SizedBox(height: 8),
                if (citasDia.isEmpty)
                  const Text('Sin citas registradas',
                      style: TextStyle(color: Colors.grey))
                else
                  for (final cita in citasDia) _CitaAgendaTile(cita: cita),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CitaAgendaTile extends StatelessWidget {
  const _CitaAgendaTile({required this.cita});

  final Cita cita;

  @override
  Widget build(BuildContext context) {
    final ini = FechaUtils.parseUtc(cita.inicio);
    final fin = FechaUtils.parseUtc(cita.fin);
    final estilo = EstadoCita.fromCodigo(cita.estado);

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => context.go('/citas/${cita.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: estilo.color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border(left: BorderSide(color: estilo.color, width: 4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (ini != null && fin != null)
                  Text(
                    '${FechaUtils.formatHora(ini)} - ${FechaUtils.formatHora(fin)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                const Spacer(),
                EstadoCitaBadge(estadoCodigo: cita.estado, compact: true),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              cita.paciente,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            Text(
              '${cita.servicio} · ${Etiquetas.modalidad(cita.modalidad)} · ${cita.fisioterapeuta}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../catalogos/data/catalogos_repository.dart';
import '../data/personal_repository.dart';
import '../domain/fisioterapeuta.dart';

/// P11 + P18 · Fisioterapeutas, editor de horarios/descansos, tarifas y ausencias.
class PersonalPage extends ConsumerWidget {
  const PersonalPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fisiosAsync = ref.watch(fisioterapeutasProvider);
    final ausenciasAsync = ref.watch(ausenciasProvider);

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const Material(
            color: Colors.white,
            child: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.medical_services_outlined), text: 'Fisioterapeutas y horarios'),
                Tab(icon: Icon(Icons.event_busy_outlined), text: 'Ausencias y permisos'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                fisiosAsync.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(
                    error: e,
                    onRetry: () => ref.invalidate(fisioterapeutasProvider),
                  ),
                  data: (fisios) => _FisiosTab(fisios: fisios),
                ),
                ausenciasAsync.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(
                    error: e,
                    onRetry: () => ref.invalidate(ausenciasProvider),
                  ),
                  data: (ausencias) => _AusenciasTab(ausencias: ausencias),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FisiosTab extends ConsumerWidget {
  const _FisiosTab({required this.fisios});

  final List<FisioterapeutaItem> fisios;

  static const _diasNombre = {
    1: 'Lunes',
    2: 'Martes',
    3: 'Miércoles',
    4: 'Jueves',
    5: 'Viernes',
    6: 'Sábado',
    7: 'Domingo',
  };

  Future<void> _editarHorarios(
    BuildContext context,
    WidgetRef ref,
    FisioterapeutaItem fisio,
    bool puedeEditar,
  ) async {
    final bloques = await ref
        .read(personalRepositoryProvider)
        .obtenerHorarios(fisio.id);
    if (!context.mounted) return;

    final editables = List<BloqueHorarioItem>.from(bloques);
    final vigenteCtrl = TextEditingController(text: FechaUtils.hoyGuatemalaYmd());

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text('Horarios · ${fisio.nombre}'),
          content: SizedBox(
            width: 520,
            height: 420,
            child: Column(
              children: [
                if (puedeEditar)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: vigenteCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Vigente desde (YYYY-MM-DD)',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.tonalIcon(
                          onPressed: () {
                            setState(() {
                              editables.add(
                                const BloqueHorarioItem(
                                  diaSemana: 1,
                                  horaInicio: '08:00',
                                  horaFin: '17:00',
                                  descansos: [
                                    DescansoItem(
                                      horaInicio: '12:00',
                                      horaFin: '13:00',
                                      descripcion: 'Almuerzo',
                                    ),
                                  ],
                                ),
                              );
                            });
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Bloque'),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: editables.isEmpty
                      ? const Center(child: Text('Sin bloques laborales vigentes'))
                      : ListView.separated(
                          itemCount: editables.length,
                          separatorBuilder: (_, _) => const Divider(),
                          itemBuilder: (_, i) {
                            final b = editables[i];
                            final ini = b.horaInicio.length >= 5
                                ? b.horaInicio.substring(0, 5)
                                : b.horaInicio;
                            final fin = b.horaFin.length >= 5
                                ? b.horaFin.substring(0, 5)
                                : b.horaFin;
                            return ListTile(
                              title: Text(
                                '${_diasNombre[b.diaSemana] ?? "Día ${b.diaSemana}"}: $ini - $fin',
                              ),
                              subtitle: Text(
                                b.descansos.isEmpty
                                    ? 'Sin descansos'
                                    : b.descansos
                                        .map((d) =>
                                            '${d.descripcion ?? "Descanso"} ${d.horaInicio.substring(0, 5)}-${d.horaFin.substring(0, 5)}')
                                        .join(', '),
                              ),
                              trailing: puedeEditar
                                  ? IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () =>
                                          setState(() => editables.removeAt(i)),
                                    )
                                  : null,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cerrar'),
            ),
            if (puedeEditar)
              FilledButton(
                onPressed: editables.isEmpty
                    ? null
                    : () async {
                        try {
                          final norm = editables
                              .map(
                                (b) => b.copyWith(
                                  horaInicio: b.horaInicio.substring(0, 5),
                                  horaFin: b.horaFin.substring(0, 5),
                                  descansos: b.descansos
                                      .map(
                                        (d) => d.copyWith(
                                          horaInicio: d.horaInicio.substring(0, 5),
                                          horaFin: d.horaFin.substring(0, 5),
                                        ),
                                      )
                                      .toList(),
                                ),
                              )
                              .toList();
                          await ref
                              .read(personalRepositoryProvider)
                              .actualizarHorarios(
                                fisioId: fisio.id,
                                vigenteDesde: vigenteCtrl.text.trim(),
                                bloques: norm,
                              );
                          if (ctx.mounted) Navigator.pop(ctx);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Horarios actualizados')),
                            );
                          }
                        } on ApiException catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.mensajeDetallado)),
                            );
                          }
                        }
                      },
                child: const Text('Guardar horario'),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _editarTarifa(
    BuildContext context,
    WidgetRef ref,
    FisioterapeutaItem fisio,
  ) async {
    final montoCtrl = TextEditingController(
      text: fisio.recargoEleccion.toStringAsFixed(2),
    );
    final fechaCtrl = TextEditingController(text: FechaUtils.hoyGuatemalaYmd());
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Tarifa elección · ${fisio.nombre}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: montoCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Recargo (Q)', helperText: 'Máximo Q 500. Q 0 = sin recargo'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: fechaCtrl,
              decoration: const InputDecoration(labelText: 'Vigente desde'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    if (ok == true) {
      final monto = double.tryParse(montoCtrl.text.trim().replaceAll(',', ''));
      if (monto == null || monto < 0) return;
      // QA RF-01: confirmar montos altos antes de guardar (el backend además pone un tope de Q 500)
      var confirmar = false;
      if (monto > 100) {
        if (!context.mounted) return;
        confirmar = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('¿Confirmar recargo alto?'),
                content: Text(
                  'Va a cobrar ${FormatoUtils.quetzales(monto)} extra a cada paciente que elija a ${fisio.nombre}. '
                  'Hoy el recargo es ${FormatoUtils.quetzales(fisio.recargoEleccion)}.',
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Revisar')),
                  FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Sí, guardar')),
                ],
              ),
            ) ??
            false;
        if (!confirmar) return;
      }
      try {
        await ref.read(personalRepositoryProvider).actualizarTarifaEleccion(
              fisioId: fisio.id,
              monto: monto,
              vigenteDesde: fechaCtrl.text.trim(),
              confirmar: confirmar,
            );
        ref.invalidate(fisioterapeutasProvider);
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuario = ref.watch(authControllerProvider).usuario;
    final esPersonal = usuario?.esPersonalClinica == true;
    final esAdmin = usuario?.esAdmin == true;

    if (fisios.isEmpty) {
      return const EmptyState(titulo: 'No hay fisioterapeutas registrados');
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: fisios.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final f = fisios[i];
        final puedeVerEste = esPersonal || usuario?.fisioterapeutaId == f.id;
        return Card(
          child: ListTile(
            title: Text(f.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(f.especialidades.join(' · ')),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  children: [
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text('Recargo: ${FormatoUtils.quetzales(f.recargoEleccion)}'),
                    ),
                    if (f.atiendeDomicilio)
                      const Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text('Domicilio'),
                      ),
                  ],
                ),
              ],
            ),
            trailing: Wrap(
              spacing: 8,
              children: [
                if (puedeVerEste)
                  OutlinedButton.icon(
                    onPressed: () =>
                        _editarHorarios(context, ref, f, esPersonal),
                    icon: const Icon(Icons.schedule),
                    label: Text(esPersonal ? 'Horarios' : 'Ver horario'),
                  ),
                if (esAdmin)
                  OutlinedButton.icon(
                    onPressed: () => _editarTarifa(context, ref, f),
                    icon: const Icon(Icons.attach_money),
                    label: const Text('Recargo'),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AusenciasTab extends ConsumerWidget {
  const _AusenciasTab({required this.ausencias});

  final List<AusenciaItem> ausencias;

  Future<void> _nuevaAusencia(BuildContext context, WidgetRef ref) async {
    final cat = await ref.read(catalogosProvider.future);
    final fisios = await ref.read(fisioterapeutasProvider.future);
    if (!context.mounted) return;
    final usuario = ref.read(authControllerProvider).usuario;
    int? fisioId = usuario?.esPersonalClinica == true
        ? fisios.firstOrNull?.id
        : usuario?.fisioterapeutaId;
    int? tipoId = cat.tiposAusencia.firstOrNull?.id;
    final inicioCtrl = TextEditingController(
      text: '${FechaUtils.hoyGuatemalaYmd()}T08:00:00Z',
    );
    final finCtrl = TextEditingController(
      text: '${FechaUtils.hoyGuatemalaYmd()}T18:00:00Z',
    );
    final motivoCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Registrar / solicitar ausencia'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (usuario?.esPersonalClinica == true)
                  DropdownButtonFormField<int>(
                    initialValue: fisioId,
                    decoration: const InputDecoration(labelText: 'Fisioterapeuta'),
                    items: [
                      for (final f in fisios)
                        DropdownMenuItem(value: f.id, child: Text(f.nombre)),
                    ],
                    onChanged: (v) => setState(() => fisioId = v),
                  ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  initialValue: tipoId,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                  items: [
                    for (final t in cat.tiposAusencia)
                      DropdownMenuItem(value: t.id, child: Text(t.nombre)),
                  ],
                  onChanged: (v) => setState(() => tipoId = v),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: inicioCtrl,
                  decoration: const InputDecoration(labelText: 'Inicio (ISO UTC)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: finCtrl,
                  decoration: const InputDecoration(labelText: 'Fin (ISO UTC)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: motivoCtrl,
                  decoration: const InputDecoration(labelText: 'Motivo'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: tipoId == null ? null : () => Navigator.pop(ctx, true),
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && tipoId != null) {
      try {
        await ref.read(personalRepositoryProvider).crearAusencia(
              fisioterapeutaId: fisioId,
              tipoAusenciaId: tipoId!,
              inicio: inicioCtrl.text.trim(),
              fin: finCtrl.text.trim(),
              motivo: motivoCtrl.text.trim(),
            );
        ref.invalidate(ausenciasProvider);
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuario = ref.watch(authControllerProvider).usuario;
    final esAdmin = usuario?.esAdmin == true;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _nuevaAusencia(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Nueva ausencia'),
      ),
      body: ausencias.isEmpty
          ? const EmptyState(titulo: 'Sin ausencias registradas')
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: ausencias.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final a = ausencias[i];
                final ini = FechaUtils.parseUtc(a.inicio);
                final fin = FechaUtils.parseUtc(a.fin);
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.event_busy),
                    title: Text(a.motivo ?? 'Ausencia #${a.id}'),
                    subtitle: Text(
                      'Fisio #${a.fisioterapeutaId} · ${ini != null ? FechaUtils.formatFechaHora(ini) : a.inicio} → ${fin != null ? FechaUtils.formatFechaHora(fin) : a.fin}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Chip(label: Text(a.estado)),
                        if (esAdmin && a.estado == 'SOLICITADA') ...[
                          IconButton(
                            tooltip: 'Aprobar',
                            icon: const Icon(Icons.check_circle_outline,
                                color: Colors.green),
                            onPressed: () async {
                              await ref
                                  .read(personalRepositoryProvider)
                                  .resolverAusencia(a.id, aprobar: true);
                              ref.invalidate(ausenciasProvider);
                            },
                          ),
                          IconButton(
                            tooltip: 'Rechazar',
                            icon: const Icon(Icons.cancel_outlined,
                                color: Colors.red),
                            onPressed: () async {
                              await ref
                                  .read(personalRepositoryProvider)
                                  .resolverAusencia(a.id, aprobar: false);
                              ref.invalidate(ausenciasProvider);
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

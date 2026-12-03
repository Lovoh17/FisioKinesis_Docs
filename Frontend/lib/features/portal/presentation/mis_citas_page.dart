import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/codigo_qr.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/estado_cita_style.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/estado_cita_badge.dart';
import '../../../core/widgets/loading_view.dart';
import '../../citas/domain/cita.dart';
import '../data/portal_repository.dart';

/// P21 · Portal del paciente: mis citas (próximas e historial).
class MisCitasPage extends ConsumerWidget {
  const MisCitasPage({super.key});

  Future<void> _cancelar(
    BuildContext context,
    WidgetRef ref,
    Cita cita,
  ) async {
    final detalleCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancelar cita'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('¿Desea cancelar su cita de ${cita.servicio}?'),
            const SizedBox(height: 12),
            TextField(
              controller: detalleCtrl,
              decoration: const InputDecoration(
                labelText: 'Motivo o comentario (opcional)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Volver'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cancelar cita'),
          ),
        ],
      ),
    );
    if (ok == true) {
      try {
        await ref.read(portalRepositoryProvider).cancelarCita(
              cita.id,
              detalle: detalleCtrl.text.trim(),
            );
        ref.invalidate(portalMisCitasProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cita cancelada')),
          );
        }
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
        }
      }
    }
  }

  Future<void> _reprogramar(
    BuildContext context,
    WidgetRef ref,
    Cita cita,
  ) async {
    final slots = await ref.read(portalRepositoryProvider).disponibilidad(
          servicioId: cita.servicioId ?? 1,
          modalidad: cita.modalidad,
          fisioterapeutaId: cita.fisioterapeutaId,
          desde: FechaUtils.hoyGuatemalaYmd(),
          dias: 7,
        );
    if (!context.mounted) return;
    HorarioLibreSlot? elegido = slots.firstOrNull;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Reprogramar cita'),
          content: SizedBox(
            width: 420,
            child: slots.isEmpty
                ? const Text('No hay horarios disponibles en los próximos 7 días.')
                : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final s in slots.take(16))
                        ChoiceChip(
                          selected: elegido == s,
                          label: Text(
                            FechaUtils.formatFechaHora(
                              FechaUtils.parseUtc(s.inicio)!,
                            ),
                          ),
                          onSelected: (_) => setState(() => elegido = s),
                        ),
                    ],
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cerrar'),
            ),
            FilledButton(
              onPressed: elegido == null ? null : () => Navigator.pop(ctx, true),
              child: const Text('Confirmar'),
            ),
          ],
        ),
      ),
    );
    if (ok == true && elegido != null) {
      try {
        await ref
            .read(portalRepositoryProvider)
            .reprogramarCita(cita.id, inicio: elegido!.inicio);
        ref.invalidate(portalMisCitasProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cita reprogramada')),
          );
        }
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
    final citasAsync = ref.watch(portalMisCitasProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => context.go('/portal/reservar'),
          icon: const Icon(Icons.add),
          label: const Text('Reservar cita'),
        ),
        body: Column(
          children: [
            const Material(
              color: Colors.white,
              child: TabBar(
                tabs: [
                  Tab(text: 'Próximas'),
                  Tab(text: 'Historial'),
                ],
              ),
            ),
            Expanded(
              child: citasAsync.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(
                  error: e,
                  onRetry: () => ref.invalidate(portalMisCitasProvider),
                ),
                data: (data) => TabBarView(
                  children: [
                    _ListaCitasPortal(
                      citas: data.proximas,
                      vacio: 'No tienes próximas citas',
                      onCancelar: (c) => _cancelar(context, ref, c),
                      onReprogramar: (c) => _reprogramar(context, ref, c),
                    ),
                    _ListaCitasPortal(
                      citas: data.historial,
                      vacio: 'Sin historial de citas',
                      onCancelar: (c) => _cancelar(context, ref, c),
                      onReprogramar: (c) => _reprogramar(context, ref, c),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListaCitasPortal extends StatelessWidget {
  const _ListaCitasPortal({
    required this.citas,
    required this.vacio,
    required this.onCancelar,
    required this.onReprogramar,
  });

  final List<Cita> citas;
  final String vacio;
  final void Function(Cita) onCancelar;
  final void Function(Cita) onReprogramar;

  @override
  Widget build(BuildContext context) {
    if (citas.isEmpty) {
      return EmptyState(
        titulo: vacio,
        icono: Icons.event_available_outlined,
        accion: FilledButton.icon(
          onPressed: () => context.go('/portal/reservar'),
          icon: const Icon(Icons.add),
          label: const Text('Reservar nueva cita'),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: citas.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final c = citas[i];
        final ini = FechaUtils.parseUtc(c.inicio)!;
        final estado = EstadoCita.fromCodigo(c.estado);
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        c.servicio,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    EstadoCitaBadge(estadoCodigo: c.estado, compact: true),
                  ],
                ),
                const SizedBox(height: 6),
                Text('Código: ${c.codigoReserva} · ${c.modalidad}'),
                Text('Fisioterapeuta: ${c.fisioterapeuta}'),
                Text('Fecha y hora: ${FechaUtils.formatFechaHora(ini)}'),
                if (c.orden != null)
                  Text(
                    'Total: ${FormatoUtils.quetzales(c.orden!.total)} · Saldo: ${FormatoUtils.quetzales(c.orden!.saldo)}',
                  ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    if (estado == EstadoCita.pendientePago && c.orden != null)
                      FilledButton.icon(
                        onPressed: () => context.go(
                          '/portal/checkout/${c.orden!.id}',
                          extra: {
                            'total': c.orden!.total,
                            'numero': c.orden!.numero,
                            'expiraEn': c.reservaExpiraEn,
                          },
                        ),
                        icon: const Icon(Icons.credit_card),
                        label: const Text('Pagar ahora'),
                      ),
                    if (!estado.esFinal)
                      OutlinedButton.icon(
                        onPressed: () => CodigoReservaQr.mostrar(context, c.codigoReserva),
                        icon: const Icon(Icons.qr_code_2_rounded),
                        label: const Text('Mi código'),
                      ),
                    if (estado.puedeReprogramar)
                      OutlinedButton.icon(
                        onPressed: () => onReprogramar(c),
                        icon: const Icon(Icons.update),
                        label: const Text('Reprogramar'),
                      ),
                    if (estado.puedeCancelar)
                      OutlinedButton.icon(
                        onPressed: () => onCancelar(c),
                        icon: const Icon(Icons.cancel_outlined),
                        label: const Text('Cancelar'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

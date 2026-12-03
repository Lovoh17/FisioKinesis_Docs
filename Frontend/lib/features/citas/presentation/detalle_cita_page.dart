import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/estado_cita_style.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/codigo_qr.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/estado_cita_badge.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../atencion/data/atencion_repository.dart';
import '../../atencion/domain/atencion.dart';
import '../../catalogos/data/catalogos_repository.dart';
import '../../../core/theme/app_theme.dart';
import '../data/citas_repository.dart';
import '../domain/cita.dart';

/// P04 · Detalle de cita y máquina de estados (RN-10).
class DetalleCitaPage extends ConsumerStatefulWidget {
  const DetalleCitaPage({super.key, required this.citaId});

  final int citaId;

  @override
  ConsumerState<DetalleCitaPage> createState() => _DetalleCitaPageState();
}

class _DetalleCitaPageState extends ConsumerState<DetalleCitaPage> {
  bool _procesando = false;

  Future<void> _ejecutar(Future<void> Function() fn, String okMsg) async {
    setState(() => _procesando = true);
    try {
      await fn();
      ref.invalidate(citaDetalleProvider(widget.citaId));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(okMsg)));
      }
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
      }
    } finally {
      if (mounted) setState(() => _procesando = false);
    }
  }

  Future<void> _dialogoCancelar(Cita cita) async {
    final cat = await ref.read(catalogosProvider.future);
    if (!mounted) return;
    int? motivoId = cat.motivosCancelacion.firstOrNull?.id;
    String canceladoPor = 'CLINICA';
    final detalleCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Cancelar cita'),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: motivoId,
                  decoration: const InputDecoration(labelText: 'Motivo'),
                  items: [
                    for (final m in cat.motivosCancelacion)
                      DropdownMenuItem(value: m.id, child: Text(m.nombre)),
                  ],
                  onChanged: (v) => setState(() => motivoId = v),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: canceladoPor,
                  decoration: const InputDecoration(labelText: 'Solicitado por'),
                  items: const [
                    DropdownMenuItem(value: 'CLINICA', child: Text('Clínica')),
                    DropdownMenuItem(value: 'PACIENTE', child: Text('Paciente')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => canceladoPor = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: detalleCtrl,
                  decoration: const InputDecoration(labelText: 'Detalle (opcional)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Volver'),
            ),
            FilledButton(
              onPressed: motivoId == null ? null : () => Navigator.pop(ctx, true),
              child: const Text('Confirmar cancelación'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && motivoId != null) {
      await _ejecutar(
        () => ref.read(citasRepositoryProvider).cancelar(
              cita.id,
              motivoId: motivoId!,
              canceladoPor: canceladoPor,
              detalle: detalleCtrl.text.trim(),
            ),
        'Cita cancelada',
      );
    }
  }

  Future<void> _dialogoReprogramar(Cita cita) async {
    final slots = await ref.read(citasRepositoryProvider).disponibilidad(
          servicioId: cita.servicioId ?? 1,
          modalidad: cita.modalidad,
          fisioterapeutaId: cita.fisioterapeutaId,
          desde: FechaUtils.hoyGuatemalaYmd(),
          dias: 7,
        );
    if (!mounted) return;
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
                      for (final s in slots.take(18))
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
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: elegido == null ? null : () => Navigator.pop(ctx, true),
              child: const Text('Reprogramar'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && elegido != null) {
      await _ejecutar(() async {
        final nueva = await ref.read(citasRepositoryProvider).reprogramar(
              cita.id,
              inicio: elegido!.inicio,
              fisioterapeutaId: elegido!.fisioterapeutaId,
              consultorioId: elegido!.consultorioId,
            );
        if (mounted) context.go('/citas/${nueva.id}');
      }, 'Cita reprogramada');
    }
  }

  @override
  Widget build(BuildContext context) {
    final citaAsync = ref.watch(citaDetalleProvider(widget.citaId));
    final usuario = ref.watch(authControllerProvider).usuario;

    return citaAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(citaDetalleProvider(widget.citaId)),
      ),
      data: (cita) {
        final estado = EstadoCita.fromCodigo(cita.estado);
        final ini = FechaUtils.parseUtc(cita.inicio)!;
        final fin = FechaUtils.parseUtc(cita.fin)!;
        final esPersonal = usuario?.esPersonalClinica == true;
        final esFisio = usuario?.esFisio == true;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go(esPersonal ? '/agenda' : '/mi-agenda'),
            ),
            title: Text('Cita ${cita.codigoReserva}'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: EstadoCitaBadge(estadoCodigo: cita.estado),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cita.paciente,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text('Servicio: ${cita.servicio} (${cita.modalidad})'),
                      Text('Fisioterapeuta: ${cita.fisioterapeuta}'),
                      Text(
                        'Horario: ${FechaUtils.formatFechaHora(ini)} - ${FechaUtils.formatHora(fin)}',
                      ),
                      if (cita.notas != null && cita.notas!.isNotEmpty)
                        Text('Notas: ${cita.notas}'),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () =>
                                context.go('/pacientes/${cita.pacienteId}'),
                            icon: const Icon(Icons.person_search),
                            label: const Text('Ver expediente'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => CodigoReservaQr.mostrar(context, cita.codigoReserva),
                            icon: const Icon(Icons.qr_code_2_rounded),
                            label: const Text('Código QR'),
                          ),
                          if (cita.planId != null)
                            OutlinedButton.icon(
                              onPressed: () =>
                                  context.go('/planes/${cita.planId}'),
                              icon: const Icon(Icons.show_chart),
                              label: const Text('Ver plan / EVA'),
                            ),
                          if (esPersonal && estado.puedeConfirmar)
                            FilledButton.tonalIcon(
                              onPressed: _procesando
                                  ? null
                                  : () => _ejecutar(
                                        () => ref
                                            .read(citasRepositoryProvider)
                                            .confirmar(cita.id, version: cita.version),
                                        'Cita confirmada',
                                      ),
                              icon: const Icon(Icons.verified_outlined),
                              label: const Text('Confirmar'),
                            ),
                          if (estado.puedeCheckIn)
                            FilledButton.tonalIcon(
                              onPressed: _procesando
                                  ? null
                                  : () => _ejecutar(
                                        () => ref
                                            .read(citasRepositoryProvider)
                                            .checkIn(cita.id),
                                        'Check-in registrado',
                                      ),
                              icon: const Icon(Icons.how_to_reg),
                              label: const Text('Check-in'),
                            ),
                          if (esFisio &&
                              (estado.puedeIniciar || estado == EstadoCita.enCurso))
                            FilledButton.icon(
                              onPressed: () =>
                                  context.go('/citas/${cita.id}/atencion'),
                              icon: Icon(
                                estado == EstadoCita.enCurso
                                    ? Icons.edit_note
                                    : Icons.play_arrow,
                              ),
                              label: Text(
                                estado == EstadoCita.enCurso
                                    ? 'Continuar atención'
                                    : 'Atender sesión',
                              ),
                            ),
                          if (esPersonal && estado.puedeReprogramar)
                            OutlinedButton.icon(
                              onPressed: _procesando
                                  ? null
                                  : () => _dialogoReprogramar(cita),
                              icon: const Icon(Icons.update),
                              label: const Text('Reprogramar'),
                            ),
                          if (esPersonal && estado.puedeNoShow)
                            OutlinedButton.icon(
                              onPressed: _procesando
                                  ? null
                                  : () => _ejecutar(
                                        () => ref
                                            .read(citasRepositoryProvider)
                                            .noShow(cita.id),
                                        'Marcada como no asistió',
                                      ),
                              icon: const Icon(Icons.person_off_outlined),
                              label: const Text('No asistió'),
                            ),
                          if (esPersonal && estado.puedeCancelar)
                            OutlinedButton.icon(
                              onPressed: _procesando
                                  ? null
                                  : () => _dialogoCancelar(cita),
                              icon: const Icon(Icons.cancel_outlined),
                              label: const Text('Cancelar'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (cita.orden != null) ...[
                const SizedBox(height: 14),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long),
                    title: Text('Orden ${cita.orden!.numero} (${cita.orden!.estado})'),
                    subtitle: Text(
                      'Total: ${FormatoUtils.quetzales(cita.orden!.total)} · Pagado: ${FormatoUtils.quetzales(cita.orden!.pagado)} · Saldo: ${FormatoUtils.quetzales(cita.orden!.saldo)}',
                    ),
                    trailing: esPersonal && cita.orden!.saldo > 0
                        ? FilledButton(
                            onPressed: () => context.go('/pagos'),
                            child: const Text('Ir a caja'),
                          )
                        : null,
                  ),
                ),
              ],
              if (cita.estado == 'COMPLETADA' &&
                  (ref.watch(authControllerProvider).usuario?.esAdmin == true ||
                      ref.watch(authControllerProvider).usuario?.fisioterapeutaId == cita.fisioterapeutaId)) ...[
                const SizedBox(height: 14),
                _NotaEvolucionCard(citaId: cita.id),
              ],
              if (cita.historial.isNotEmpty) ...[
                const SizedBox(height: 14),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Historial de cambios',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        for (final h in cita.historial)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.history, size: 18),
                            title: Text(h.de == null
                                ? EstadoCita.fromCodigo(h.a).etiqueta
                                : '${EstadoCita.fromCodigo(h.de!).etiqueta} → ${EstadoCita.fromCodigo(h.a).etiqueta}'),
                            subtitle: h.comentario != null ? Text(h.comentario!) : null,
                            trailing: h.fecha != null
                                ? Text(
                                    FechaUtils.formatFechaHora(
                                      FechaUtils.parseUtc(h.fecha)!,
                                    ),
                                    style: Theme.of(context).textTheme.bodySmall,
                                  )
                                : null,
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

final _notaCitaProvider = FutureProvider.autoDispose.family<NotaEvolucion?, int>(
  (ref, citaId) => ref.watch(atencionRepositoryProvider).verNota(citaId),
);

/// Nota de evolución registrada al finalizar la atención (solo fisio tratante y admin).
class _NotaEvolucionCard extends ConsumerWidget {
  const _NotaEvolucionCard({required this.citaId});

  final int citaId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tt = Theme.of(context).textTheme;
    final nota = ref.watch(_notaCitaProvider(citaId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: nota.when(
          loading: () => const SizedBox(height: 40, child: Center(child: CircularProgressIndicator(strokeWidth: 2))),
          error: (e, _) => Text('No se pudo cargar la nota de evolución.', style: tt.bodySmall),
          data: (n) => n == null
              ? Text('Sin nota de evolución.', style: tt.bodySmall)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nota de evolución', style: tt.titleMedium),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _Eva(titulo: 'Dolor al inicio', valor: n.evaInicial),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Icon(Icons.arrow_forward_rounded, color: Marca.grisClaro),
                        ),
                        _Eva(titulo: 'Dolor al final', valor: n.evaFinal),
                      ],
                    ),
                    if (n.tecnicas.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Wrap(spacing: 6, runSpacing: 6, children: [for (final t in n.tecnicas) Chip(label: Text(t))]),
                    ],
                    if ((n.observaciones ?? '').isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text('Observaciones', style: tt.labelLarge),
                      const SizedBox(height: 4),
                      Text(n.observaciones!),
                    ],
                    if ((n.indicaciones ?? '').isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text('Indicaciones para casa', style: tt.labelLarge),
                      const SizedBox(height: 4),
                      Text(n.indicaciones!),
                    ],
                    for (final a in n.adendums) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Marca.fondo, borderRadius: BorderRadius.circular(8)),
                        child: Text('Adendum: ${a.texto}', style: tt.bodySmall),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}

class _Eva extends StatelessWidget {
  const _Eva({required this.titulo, required this.valor});

  final String titulo;
  final int? valor;

  @override
  Widget build(BuildContext context) {
    final v = valor ?? 0;
    final color = v >= 7 ? Marca.error : (v >= 4 ? Marca.aviso : Marca.exito);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 2),
        Text(valor == null ? '—' : '$v / 10',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: valor == null ? Marca.gris : color)),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/horarios_por_dia.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../catalogos/domain/catalogos.dart';
import '../../citas/domain/cita.dart';
import '../../personal/domain/fisioterapeuta.dart';
import '../data/portal_repository.dart';

/// P19 · Portal del paciente: reservar cita (Servicio → Fisio → Horario → Resumen).
class ReservarPage extends ConsumerStatefulWidget {
  const ReservarPage({super.key});

  @override
  ConsumerState<ReservarPage> createState() => _ReservarPageState();
}

class _ReservarPageState extends ConsumerState<ReservarPage> {
  int _paso = 0;

  ServicioItem? _servicio;
  String _modalidad = 'CLINICA';

  List<FisioterapeutaItem> _fisios = [];
  bool _cargandoFisios = false;
  FisioterapeutaItem? _fisioElegido; // null = "Cualquier fisioterapeuta"

  List<HorarioLibreSlot> _slots = [];
  bool _cargandoSlots = false;
  HorarioLibreSlot? _slotElegido;

  String _pago = 'ONLINE';
  bool _reservando = false;
  String? _error;

  Future<void> _cargarFisios() async {
    if (_servicio == null) return;
    setState(() {
      _cargandoFisios = true;
      _error = null;
      _fisioElegido = null;
    });
    try {
      final list = await ref.read(portalRepositoryProvider).fisioterapeutas(
            servicioId: _servicio!.id,
            modalidad: _modalidad,
          );
      if (mounted) setState(() => _fisios = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _cargandoFisios = false);
    }
  }

  Future<void> _cargarSlots() async {
    if (_servicio == null) return;
    setState(() {
      _cargandoSlots = true;
      _error = null;
      _slotElegido = null;
    });
    try {
      final list = await ref.read(portalRepositoryProvider).disponibilidad(
            servicioId: _servicio!.id,
            modalidad: _modalidad,
            fisioterapeutaId: _fisioElegido?.id,
            desde: FechaUtils.hoyGuatemalaYmd(),
            dias: 7,
          );
      if (mounted) setState(() => _slots = list);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _cargandoSlots = false);
    }
  }

  Future<void> _confirmarReserva() async {
    if (_servicio == null || _slotElegido == null) return;
    setState(() {
      _reservando = true;
      _error = null;
    });
    try {
      final res = await ref.read(portalRepositoryProvider).reservar(
            servicioId: _servicio!.id,
            modalidad: _modalidad,
            fisioterapeutaId: _fisioElegido?.id,
            inicio: _slotElegido!.inicio,
            pago: _pago,
          );
      ref.invalidate(portalMisCitasProvider);
      ref.invalidate(portalMisOrdenesProvider);
      if (!mounted) return;
      if (_pago == 'ONLINE') {
        context.go(
          '/portal/checkout/${res.orden.id}',
          extra: {
            'total': res.orden.total,
            'numero': res.orden.numero,
            'expiraEn': res.expiraEn,
          },
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Reserva confirmada: ${res.cita.codigoReserva}')),
        );
        context.go('/portal/citas');
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _reservando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final serviciosAsync = ref.watch(portalServiciosProvider);

    return serviciosAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(portalServiciosProvider),
      ),
      data: (servicios) {
        if (servicios.isEmpty) {
          return const EmptyState(
            titulo: 'No hay servicios disponibles para reserva en línea',
          );
        }
        _servicio ??= servicios.first;
        final precioBase = _servicio!.precios[_modalidad] ??
            _servicio!.precios['CLINICA'] ??
            0.0;
        final recargo = _fisioElegido?.recargoEleccion ?? 0.0;
        final totalEstimado = precioBase + recargo;

        return Stepper(
          type: MediaQuery.sizeOf(context).width >= 720
              ? StepperType.horizontal
              : StepperType.vertical,
          currentStep: _paso,
          onStepContinue: () {
            if (_paso == 0 && _servicio != null) {
              setState(() => _paso = 1);
              _cargarFisios();
            } else if (_paso == 1) {
              setState(() => _paso = 2);
              _cargarSlots();
            } else if (_paso == 2 && _slotElegido != null) {
              setState(() => _paso = 3);
            } else if (_paso == 3) {
              _confirmarReserva();
            }
          },
          onStepCancel: () {
            if (_paso > 0) setState(() => _paso -= 1);
          },
          controlsBuilder: (_, details) => Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                if (_paso > 0) ...[
                  OutlinedButton(
                    onPressed: details.onStepCancel,
                    child: const Text('Atrás'),
                  ),
                  const SizedBox(width: 10),
                ],
                FilledButton(
                  onPressed: _reservando ? null : details.onStepContinue,
                  child: Text(
                    _paso == 3
                        ? (_reservando
                            ? 'Reservando...'
                            : (_pago == 'ONLINE'
                                ? 'Continuar al pago'
                                : 'Confirmar reserva'))
                        : 'Siguiente',
                  ),
                ),
              ],
            ),
          ),
          steps: [
            Step(
              title: const Text('Servicio'),
              isActive: _paso >= 0,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final s in servicios)
                    Card(
                      color: _servicio?.id == s.id
                          ? Theme.of(context)
                              .colorScheme
                              .primaryContainer
                              .withValues(alpha: 0.4)
                          : null,
                      child: ListTile(
                        title: Text(s.nombre),
                        subtitle: Text(
                          '${FormatoUtils.duracion(s.duracionMin)} · Desde ${FormatoUtils.quetzales(s.precios['CLINICA'] ?? 0)}',
                        ),
                        trailing: _servicio?.id == s.id
                            ? const Icon(Icons.check_circle)
                            : null,
                        onTap: () => setState(() => _servicio = s),
                      ),
                    ),
                  const SizedBox(height: 12),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'CLINICA', label: Text('En clínica')),
                      ButtonSegment(value: 'DOMICILIO', label: Text('A domicilio')),
                    ],
                    selected: {_modalidad},
                    onSelectionChanged: (s) =>
                        setState(() => _modalidad = s.first),
                  ),
                ],
              ),
            ),
            Step(
              title: const Text('Fisioterapeuta'),
              isActive: _paso >= 1,
              content: _cargandoFisios
                  ? const LoadingView()
                  : Column(
                      children: [
                        Card(
                          color: _fisioElegido == null
                              ? Theme.of(context)
                                  .colorScheme
                                  .primaryContainer
                                  .withValues(alpha: 0.35)
                              : null,
                          child: ListTile(
                            leading: const Icon(Icons.auto_awesome),
                            title: const Text('Cualquier fisioterapeuta'),
                            subtitle: const Text('Primer horario libre · Sin recargo'),
                            trailing: const Text('Q 0.00'),
                            onTap: () => setState(() => _fisioElegido = null),
                          ),
                        ),
                        for (final f in _fisios)
                          Card(
                            color: _fisioElegido?.id == f.id
                                ? Theme.of(context)
                                    .colorScheme
                                    .primaryContainer
                                    .withValues(alpha: 0.35)
                                : null,
                            child: ListTile(
                              leading: const Icon(Icons.person_outline),
                              title: Text(f.nombre),
                              subtitle: Text(f.especialidades.join(' · ')),
                              trailing: Text(
                                f.recargoEleccion > 0
                                    ? '+ ${FormatoUtils.quetzales(f.recargoEleccion)}'
                                    : 'Sin recargo',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              onTap: () => setState(() => _fisioElegido = f),
                            ),
                          ),
                      ],
                    ),
            ),
            Step(
              title: const Text('Horario'),
              isActive: _paso >= 2,
              content: _cargandoSlots
                  ? const LoadingView(mensaje: 'Consultando horarios...')
                  : _slots.isEmpty
                      ? const EmptyState(titulo: 'Sin horarios disponibles')
                      : HorariosPorDia(
                          slots: _slots,
                          seleccionado: _slotElegido,
                          onSeleccionar: (s) => setState(() => _slotElegido = s),
                        ),
            ),
            Step(
              title: const Text('Resumen'),
              isActive: _paso >= 3,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_error != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(_error!),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Text('Servicio: ${_servicio!.nombre} ($_modalidad)'),
                  Text(
                    'Fisioterapeuta: ${_fisioElegido?.nombre ?? "Asignación automática"}',
                  ),
                  if (_slotElegido != null)
                    Text(
                      'Fecha y hora: ${FechaUtils.formatFechaHora(FechaUtils.parseUtc(_slotElegido!.inicio)!)}',
                    ),
                  const Divider(height: 20),
                  Text('Sesión: ${FormatoUtils.quetzales(precioBase)}'),
                  if (recargo > 0)
                    Text('Recargo por elección: ${FormatoUtils.quetzales(recargo)}'),
                  Text(
                    'Total: ${FormatoUtils.quetzales(totalEstimado)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 14),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'ONLINE',
                        label: Text('Pagar ahora (simulado)'),
                      ),
                      ButtonSegment(
                        value: 'EN_CLINICA',
                        label: Text('Pagar en clínica'),
                      ),
                    ],
                    selected: {_pago},
                    onSelectionChanged: (s) => setState(() => _pago = s.first),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

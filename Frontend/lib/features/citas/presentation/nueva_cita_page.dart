import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/horarios_por_dia.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../catalogos/data/catalogos_repository.dart';
import '../../catalogos/domain/catalogos.dart';
import '../../pacientes/data/pacientes_repository.dart';
import '../../pacientes/domain/paciente.dart';
import '../../personal/data/personal_repository.dart';
import '../data/citas_repository.dart';
import '../domain/cita.dart';

/// P03 · Wizard de 4 pasos para agendar una nueva cita desde recepción/admin.
class NuevaCitaPage extends ConsumerStatefulWidget {
  const NuevaCitaPage({super.key, this.fisioId, this.fecha, this.inicioSugerido});

  /// Precargado desde un hueco libre del calendario.
  final int? fisioId;
  final String? fecha; // YYYY-MM-DD (Guatemala)
  final String? inicioSugerido; // ISO UTC

  @override
  ConsumerState<NuevaCitaPage> createState() => _NuevaCitaPageState();
}

class _NuevaCitaPageState extends ConsumerState<NuevaCitaPage> {
  int _paso = 0;

  // Paso 1: Paciente
  final _buscarCtrl = TextEditingController();
  List<Paciente> _pacientes = [];
  bool _buscandoPacientes = false;
  Paciente? _paciente;

  // Paso 2: Servicio, modalidad y fisio
  ServicioItem? _servicio;
  String _modalidad = 'CLINICA';
  int? _fisioId;

  // Paso 3: Disponibilidad
  List<HorarioLibreSlot> _slots = [];
  bool _cargandoSlots = false;
  String? _slotsError;
  HorarioLibreSlot? _slotElegido;

  // Paso 4: Notas y guardar
  final _notasCtrl = TextEditingController();

  // Citas recurrentes (RF-20)
  bool _repetir = false;
  final Set<int> _diasRepetir = {};
  int _sesiones = 10;
  bool _guardando = false;
  String? _errorGuardar;

  @override
  void initState() {
    super.initState();
    _fisioId = widget.fisioId;
    Future.microtask(_buscarPacientes);
  }

  /// RF-20 · Crea la serie de citas y muestra cuáles se agendaron y cuáles chocaron.
  Future<void> _crearSerie() async {
    final inicioLocal = FechaUtils.aGuatemala(FechaUtils.parseUtc(_slotElegido!.inicio)!);
    final dias = _diasRepetir.isEmpty ? {inicioLocal.weekday} : _diasRepetir;
    try {
      final r = await guardApi(() async => (await ref.read(dioProvider).post<Map<String, dynamic>>('/citas/recurrentes', data: {
            'pacienteId': _paciente!.id,
            'servicioId': _servicio!.id,
            'modalidad': _modalidad,
            'fisioterapeutaId': _fisioId ?? _slotElegido!.fisioterapeutaId,
            'fisioElegido': _fisioId != null,
            'fechaInicio': FechaUtils.formatYmd(inicioLocal),
            'hora': '${inicioLocal.hour.toString().padLeft(2, '0')}:${inicioLocal.minute.toString().padLeft(2, '0')}',
            'diasSemana': dias.toList()..sort(),
            'sesiones': _sesiones,
            if (_notasCtrl.text.trim().isNotEmpty) 'notas': _notasCtrl.text.trim(),
          })).data!);
      final creadas = (r['creadas'] as List).cast<Map<String, dynamic>>();
      final fallidas = (r['fallidas'] as List).cast<Map<String, dynamic>>();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('${creadas.length} de $_sesiones citas agendadas'),
          content: SizedBox(
            width: 420,
            child: ListView(shrinkWrap: true, children: [
              for (final c in creadas)
                ListTile(dense: true, leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                    title: Text(FechaUtils.formatFechaHora(FechaUtils.parseUtc(c['inicio'] as String)!))),
              for (final f in fallidas)
                ListTile(dense: true, leading: const Icon(Icons.block, color: Colors.orange),
                    title: Text(f['fecha'] as String), subtitle: Text(f['motivo'] as String)),
            ]),
          ),
          actions: [FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Listo'))],
        ),
      );
      if (mounted) context.go('/agenda');
    } on ApiException catch (e) {
      if (mounted) setState(() => _errorGuardar = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  void dispose() {
    _buscarCtrl.dispose();
    _notasCtrl.dispose();
    super.dispose();
  }

  Future<void> _buscarPacientes() async {
    setState(() => _buscandoPacientes = true);
    try {
      final res = await ref
          .read(pacientesRepositoryProvider)
          .buscar(query: _buscarCtrl.text);
      if (mounted) setState(() => _pacientes = res);
    } catch (_) {
      // Manejado en UI si está vacío
    } finally {
      if (mounted) setState(() => _buscandoPacientes = false);
    }
  }

  Future<void> _cargarDisponibilidad() async {
    if (_servicio == null) return;
    setState(() {
      _cargandoSlots = true;
      _slotsError = null;
      _slotElegido = null;
    });
    try {
      final res = await ref.read(citasRepositoryProvider).disponibilidad(
            servicioId: _servicio!.id,
            modalidad: _modalidad,
            fisioterapeutaId: _fisioId,
            desde: widget.fecha ?? FechaUtils.hoyGuatemalaYmd(),
            dias: 7,
          );
      if (mounted) {
        setState(() {
          _slots = res;
          // Si venimos de un hueco del calendario, se preselecciona ese horario
          if (widget.inicioSugerido != null) {
            final sugerido = FechaUtils.parseUtc(widget.inicioSugerido);
            _slotElegido = res.where((s) => FechaUtils.parseUtc(s.inicio) == sugerido).firstOrNull;
          }
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _slotsError = e.mensajeDetallado);
    } catch (e) {
      if (mounted) setState(() => _slotsError = e.toString());
    } finally {
      if (mounted) setState(() => _cargandoSlots = false);
    }
  }

  Future<void> _confirmarCita() async {
    if (_paciente == null || _servicio == null || _slotElegido == null) return;
    setState(() {
      _guardando = true;
      _errorGuardar = null;
    });
    if (_repetir) {
      await _crearSerie();
      return;
    }
    try {
      final cita = await ref.read(citasRepositoryProvider).crear(
            pacienteId: _paciente!.id,
            servicioId: _servicio!.id,
            modalidad: _modalidad,
            inicio: _slotElegido!.inicio,
            fisioterapeutaId: _fisioId ?? _slotElegido!.fisioterapeutaId,
            fisioElegido: _fisioId != null,
            consultorioId: _slotElegido!.consultorioId,
            notas: _notasCtrl.text.trim(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cita creada: ${cita.codigoReserva}')),
        );
        context.go('/citas/${cita.id}');
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _errorGuardar = e.mensajeDetallado);
    } catch (e) {
      if (mounted) setState(() => _errorGuardar = e.toString());
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final catAsync = ref.watch(catalogosProvider);
    final fisiosAsync = ref.watch(fisioterapeutasProvider);

    return catAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(catalogosProvider),
      ),
      data: (cat) {
        _servicio ??= cat.servicios.firstOrNull;
        final fisios = fisiosAsync.value ?? const [];

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go('/agenda'),
            ),
            title: const Text('Nueva cita'),
          ),
          body: Stepper(
            type: MediaQuery.sizeOf(context).width >= 720
                ? StepperType.horizontal
                : StepperType.vertical,
            currentStep: _paso,
            onStepContinue: () {
              if (_paso == 0 && _paciente != null) {
                setState(() => _paso = 1);
              } else if (_paso == 1 && _servicio != null) {
                setState(() => _paso = 2);
                _cargarDisponibilidad();
              } else if (_paso == 2 && _slotElegido != null) {
                setState(() => _paso = 3);
              } else if (_paso == 3) {
                _confirmarCita();
              }
            },
            onStepCancel: () {
              if (_paso > 0) setState(() => _paso -= 1);
            },
            controlsBuilder: (ctx, details) {
              return Padding(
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
                      onPressed: _guardando ? null : details.onStepContinue,
                      child: Text(
                        _paso == 3
                            ? (_guardando ? 'Guardando...' : 'Agendar cita')
                            : 'Siguiente',
                      ),
                    ),
                  ],
                ),
              );
            },
            steps: [
              Step(
                title: const Text('Paciente'),
                isActive: _paso >= 0,
                state: _paciente != null && _paso > 0
                    ? StepState.complete
                    : StepState.indexed,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _buscarCtrl,
                            onSubmitted: (_) => _buscarPacientes(),
                            decoration: const InputDecoration(
                              labelText: 'Buscar por nombre, teléfono o expediente',
                              prefixIcon: Icon(Icons.search),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: _buscarPacientes,
                          child: const Text('Buscar'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_buscandoPacientes)
                      const LinearProgressIndicator()
                    else if (_pacientes.isEmpty)
                      const Text('No se encontraron pacientes.')
                    else
                      SizedBox(
                        height: 240,
                        child: ListView.builder(
                          itemCount: _pacientes.length,
                          itemBuilder: (_, i) {
                            final p = _pacientes[i];
                            final selected = _paciente?.id == p.id;
                            return ListTile(
                              selected: selected,
                              leading: Icon(
                                selected
                                    ? Icons.check_circle
                                    : Icons.person_outline,
                              ),
                              title: Text(p.nombreCompleto),
                              subtitle: Text(
                                '${p.codigoExpediente} · ${p.telefonoPrincipal ?? "Sin teléfono"}',
                              ),
                              trailing: p.alertaInasistencia
                                  ? Chip(
                                      backgroundColor:
                                          Colors.orange.withValues(alpha: 0.18),
                                      label: Text('${p.noShows90d} no-shows'),
                                    )
                                  : null,
                              onTap: () => setState(() => _paciente = p),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
              Step(
                title: const Text('Servicio'),
                isActive: _paso >= 1,
                state: _paso > 1 ? StepState.complete : StepState.indexed,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<ServicioItem>(
                      initialValue: _servicio,
                      decoration: const InputDecoration(labelText: 'Servicio'),
                      items: [
                        for (final s in cat.servicios)
                          DropdownMenuItem(
                            value: s,
                            child: Text(
                              '${s.nombre} (${FormatoUtils.duracion(s.duracionMin)})',
                            ),
                          ),
                      ],
                      onChanged: (v) => setState(() => _servicio = v),
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _modalidad,
                      decoration: const InputDecoration(labelText: 'Modalidad'),
                      items: [
                        for (final m in cat.modalidades)
                          DropdownMenuItem(
                            value: m.codigo,
                            child: Text(m.nombre),
                          ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _modalidad = v);
                      },
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<int?>(
                      initialValue: _fisioId,
                      decoration: const InputDecoration(
                        labelText: 'Fisioterapeuta',
                      ),
                      items: [
                        const DropdownMenuItem<int?>(
                          value: null,
                          child: Text('Cualquiera (primer horario disponible)'),
                        ),
                        for (final f in fisios)
                          DropdownMenuItem<int?>(
                            value: f.id,
                            child: Text(
                              '${f.nombre} (+${FormatoUtils.quetzales(f.recargoEleccion)})',
                            ),
                          ),
                      ],
                      onChanged: (v) => setState(() => _fisioId = v),
                    ),
                  ],
                ),
              ),
              Step(
                title: const Text('Horario'),
                isActive: _paso >= 2,
                state: _slotElegido != null && _paso > 2
                    ? StepState.complete
                    : StepState.indexed,
                content: _cargandoSlots
                    ? const LoadingView(mensaje: 'Buscando horarios libres...')
                    : _slotsError != null
                        ? ErrorView(
                            error: _slotsError!,
                            onRetry: _cargarDisponibilidad,
                          )
                        : _slots.isEmpty
                            ? const EmptyState(
                                titulo: 'Sin horarios disponibles en los próximos 7 días',
                              )
                            : HorariosPorDia(
                                slots: _slots,
                                seleccionado: _slotElegido,
                                onSeleccionar: (s) => setState(() => _slotElegido = s),
                              ),
              ),
              Step(
                title: const Text('Confirmar'),
                isActive: _paso >= 3,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_errorGuardar != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(_errorGuardar!),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (_paciente != null)
                      Text('Paciente: ${_paciente!.nombreCompleto}'),
                    if (_servicio != null)
                      Text('Servicio: ${_servicio!.nombre} ($_modalidad)'),
                    if (_slotElegido != null)
                      Text(
                        'Fecha y hora: ${FechaUtils.formatFechaHora(FechaUtils.parseUtc(_slotElegido!.inicio)!)}',
                      ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: _repetir,
                      onChanged: (v) => setState(() => _repetir = v),
                      title: const Text('Repetir (plan de varias sesiones)'),
                      subtitle: const Text('Agenda la misma hora en los días elegidos hasta completar las sesiones.'),
                    ),
                    if (_repetir) ...[
                      Wrap(spacing: 6, children: [
                        for (final (d, l) in const [(1, 'L'), (2, 'M'), (3, 'X'), (4, 'J'), (5, 'V'), (6, 'S')])
                          FilterChip(
                            label: Text(l),
                            selected: _diasRepetir.contains(d),
                            onSelected: (s) => setState(() => s ? _diasRepetir.add(d) : _diasRepetir.remove(d)),
                          ),
                      ]),
                      const SizedBox(height: 8),
                      Row(children: [
                        const Text('Sesiones:'),
                        IconButton(onPressed: _sesiones > 2 ? () => setState(() => _sesiones--) : null, icon: const Icon(Icons.remove_circle_outline)),
                        Text('$_sesiones', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                        IconButton(onPressed: _sesiones < 30 ? () => setState(() => _sesiones++) : null, icon: const Icon(Icons.add_circle_outline)),
                      ]),
                      const Text('Si no elige días, se repite el mismo día de la semana.', style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 8),
                    ],
                    TextField(
                      controller: _notasCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Notas de la cita (opcional)',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

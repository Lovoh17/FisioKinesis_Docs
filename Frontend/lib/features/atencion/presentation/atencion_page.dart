import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/estado_cita_style.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../catalogos/data/catalogos_repository.dart';
import '../../citas/data/citas_repository.dart';
import '../../citas/domain/cita.dart';
import '../../../core/utils/etiquetas.dart';
import '../data/atencion_repository.dart';

/// P08 · Atención de sesión y nota de evolución clínica (Fisioterapeuta).
class AtencionPage extends ConsumerStatefulWidget {
  const AtencionPage({super.key, required this.citaId});

  final int citaId;

  @override
  ConsumerState<AtencionPage> createState() => _AtencionPageState();
}

class _AtencionPageState extends ConsumerState<AtencionPage> {
  Timer? _timer;
  int _segundos = 0;
  double _evaInicial = 5;
  double _evaFinal = 3;
  final Set<int> _tecnicasIds = {};
  final _obsCtrl = TextEditingController();
  final _indCtrl = TextEditingController();
  bool _procesando = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _segundos += 1);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _obsCtrl.dispose();
    _indCtrl.dispose();
    super.dispose();
  }

  String _formatoCronometro(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final r = (s % 60).toString().padLeft(2, '0');
    return '$m:$r';
  }

  Future<void> _iniciar() async {
    setState(() => _procesando = true);
    try {
      await ref.read(atencionRepositoryProvider).iniciarCita(widget.citaId);
      ref.invalidate(citaDetalleProvider(widget.citaId));
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
      }
    } finally {
      if (mounted) setState(() => _procesando = false);
    }
  }

  Future<void> _finalizar() async {
    setState(() => _procesando = true);
    try {
      final res = await ref.read(atencionRepositoryProvider).finalizarCita(
            widget.citaId,
            evaInicial: _evaInicial.round(),
            evaFinal: _evaFinal.round(),
            observaciones: _obsCtrl.text.trim(),
            indicaciones: _indCtrl.text.trim(),
            tecnicas: _tecnicasIds.toList(),
          );
      ref.invalidate(citaDetalleProvider(widget.citaId));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Atención finalizada y nota guardada')),
        );
        final plan = res['plan'];
        if (plan is Map<String, dynamic> && plan['alcanzoPrescritas'] == true) {
          context.go('/planes/${plan['id']}');
        } else {
          context.go('/citas/${widget.citaId}');
        }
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

  @override
  Widget build(BuildContext context) {
    final citaAsync = ref.watch(citaDetalleProvider(widget.citaId));
    final catAsync = ref.watch(catalogosProvider);

    return citaAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(citaDetalleProvider(widget.citaId)),
      ),
      data: (Cita cita) {
        final estado = EstadoCita.fromCodigo(cita.estado);
        final tecnicas = catAsync.value?.tecnicas ?? const [];

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go('/citas/${cita.id}'),
            ),
            title: Text('Atención · ${cita.paciente}'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Chip(
                  avatar: const Icon(Icons.timer_outlined, size: 16),
                  label: Text(_formatoCronometro(_segundos)),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: ListTile(
                  title: Text('${cita.servicio} · ${Etiquetas.modalidad(cita.modalidad)}'),
                  subtitle: Text('Estado actual: ${estado.etiqueta}'),
                  trailing: estado != EstadoCita.enCurso && estado.puedeIniciar
                      ? FilledButton.icon(
                          onPressed: _procesando ? null : _iniciar,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Iniciar sesión'),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EVA inicial: ${_evaInicial.round()} / 10',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Slider(
                        value: _evaInicial,
                        min: 0,
                        max: 10,
                        divisions: 10,
                        label: _evaInicial.round().toString(),
                        onChanged: (v) => setState(() => _evaInicial = v),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Técnicas aplicadas',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          for (final t in tecnicas)
                            FilterChip(
                              selected: _tecnicasIds.contains(t.id),
                              label: Text(t.nombre),
                              onSelected: (sel) => setState(() {
                                if (sel) {
                                  _tecnicasIds.add(t.id);
                                } else {
                                  _tecnicasIds.remove(t.id);
                                }
                              }),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _obsCtrl,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Observaciones clínicas',
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _indCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Indicaciones / ejercicios para casa',
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'EVA final: ${_evaFinal.round()} / 10',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Slider(
                        value: _evaFinal,
                        min: 0,
                        max: 10,
                        divisions: 10,
                        label: _evaFinal.round().toString(),
                        onChanged: (v) => setState(() => _evaFinal = v),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FilledButton.icon(
                            onPressed: (_procesando || estado != EstadoCita.enCurso)
                                ? null
                                : _finalizar,
                            icon: const Icon(Icons.check_circle_outline),
                            label: Text(
                              estado == EstadoCita.enCurso
                                  ? 'Finalizar sesión'
                                  : 'Primero presione Iniciar sesión',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

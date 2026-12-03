import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/atencion_repository.dart';

/// P09 · Plan de tratamiento: progreso y gráfica de evolución de la EVA.
class PlanPage extends ConsumerWidget {
  const PlanPage({super.key, required this.planId});

  final int planId;

  Future<void> _cerrar(BuildContext context, WidgetRef ref) async {
    String estado = 'COMPLETADO';
    final motivoCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Cerrar plan de tratamiento'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: estado,
                decoration: const InputDecoration(labelText: 'Resultado'),
                items: const [
                  DropdownMenuItem(value: 'COMPLETADO', child: Text('Completado')),
                  DropdownMenuItem(value: 'ABANDONADO', child: Text('Abandonado')),
                  DropdownMenuItem(value: 'DERIVADO', child: Text('Derivado')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => estado = v);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: motivoCtrl,
                decoration: const InputDecoration(labelText: 'Motivo / comentario'),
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
              child: const Text('Cerrar plan'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      try {
        await ref.read(atencionRepositoryProvider).cerrarPlan(
              planId,
              estado: estado,
              motivo: motivoCtrl.text.trim(),
            );
        ref.invalidate(planDetalleProvider(planId));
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
    final planAsync = ref.watch(planDetalleProvider(planId));

    return planAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(planDetalleProvider(planId)),
      ),
      data: (plan) {
        final progreso = plan.sesionesPrescritas > 0
            ? (plan.sesionesRealizadas / plan.sesionesPrescritas).clamp(0.0, 1.0)
            : 0.0;

        final spotsInicial = <FlSpot>[];
        final spotsFinal = <FlSpot>[];
        for (var i = 0; i < plan.evolucion.length; i++) {
          final p = plan.evolucion[i];
          if (p.evaInicial != null) {
            spotsInicial.add(FlSpot(i.toDouble() + 1, p.evaInicial!.toDouble()));
          }
          if (p.evaFinal != null) {
            spotsFinal.add(FlSpot(i.toDouble() + 1, p.evaFinal!.toDouble()));
          }
        }

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go('/pacientes/${plan.pacienteId}'),
            ),
            title: Text('Plan · ${plan.diagnostico}'),
            actions: [
              if (plan.estado == 'ACTIVO')
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: FilledButton.tonal(
                    onPressed: () => _cerrar(context, ref),
                    child: const Text('Cerrar plan'),
                  ),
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
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              plan.diagnostico,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          Chip(label: Text(plan.estado)),
                        ],
                      ),
                      if (plan.objetivo != null) ...[
                        const SizedBox(height: 6),
                        Text('Objetivo: ${plan.objetivo}'),
                      ],
                      const SizedBox(height: 14),
                      LinearProgressIndicator(
                        value: progreso,
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sesiones realizadas: ${plan.sesionesRealizadas} de ${plan.sesionesPrescritas} (restantes: ${plan.sesionesRestantes})',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Evolución del dolor (EVA 0-10)',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      if (spotsInicial.isEmpty && spotsFinal.isEmpty)
                        const Text('Aún no hay sesiones completadas con EVA.')
                      else
                        SizedBox(
                          height: 240,
                          child: LineChart(
                            LineChartData(
                              minY: 0,
                              maxY: 10,
                              titlesData: const FlTitlesData(
                                rightTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                topTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                              ),
                              lineBarsData: [
                                if (spotsInicial.isNotEmpty)
                                  LineChartBarData(
                                    spots: spotsInicial,
                                    color: Colors.orange,
                                    barWidth: 3,
                                    isCurved: true,
                                  ),
                                if (spotsFinal.isNotEmpty)
                                  LineChartBarData(
                                    spots: spotsFinal,
                                    color: const Color(0xFF0E7C7B),
                                    barWidth: 3,
                                    isCurved: true,
                                  ),
                              ],
                            ),
                          ),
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

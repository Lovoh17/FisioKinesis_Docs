import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/utils/descargas.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../catalogos/data/catalogos_repository.dart';
import '../data/pagos_repository.dart';
import '../domain/orden.dart';

/// P10 · Caja: órdenes, saldos y registro de pagos (ADMIN / RECEPCION).
class CajaPage extends ConsumerStatefulWidget {
  const CajaPage({super.key});

  @override
  ConsumerState<CajaPage> createState() => _CajaPageState();
}

class _CajaPageState extends ConsumerState<CajaPage> {
  bool _soloConSaldo = true;

  Future<void> _cobrar(Orden orden) async {
    final cat = await ref.read(catalogosProvider.future);
    if (!mounted) return;
    final metodos = cat.metodosPago.where((m) => !m.enLinea).toList();
    String metodo = metodos.isNotEmpty
        ? metodos.first.codigo
        : (cat.metodosPago.firstOrNull?.codigo ?? 'EFECTIVO');
    final montoCtrl = TextEditingController(text: orden.saldo.toStringAsFixed(2));
    final refCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text('Cobrar orden ${orden.numero}'),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Saldo pendiente: ${FormatoUtils.quetzales(orden.saldo)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: metodo,
                  decoration: const InputDecoration(labelText: 'Método de pago'),
                  items: [
                    for (final m in cat.metodosPago)
                      DropdownMenuItem(value: m.codigo, child: Text(m.nombre)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => metodo = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: montoCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Monto (Q)'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: refCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Referencia / boleta (opcional)',
                  ),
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
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Registrar pago'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      final monto = double.tryParse(montoCtrl.text.trim());
      if (monto == null || monto <= 0) return;
      try {
        await ref.read(pagosRepositoryProvider).registrarPago(
              ordenId: orden.id,
              metodo: metodo,
              monto: monto,
              referencia: refCtrl.text.trim(),
            );
        ref.invalidate(ordenesProvider(_soloConSaldo));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Pago registrado correctamente')),
          );
        }
      } on ApiException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ordenesAsync = ref.watch(ordenesProvider(_soloConSaldo));

    return Column(
      children: [
        Material(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Pendientes de cobro')),
                    ButtonSegment(value: false, label: Text('Todas las órdenes')),
                  ],
                  selected: {_soloConSaldo},
                  onSelectionChanged: (s) =>
                      setState(() => _soloConSaldo = s.first),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Actualizar',
                  onPressed: () => ref.invalidate(ordenesProvider(_soloConSaldo)),
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ordenesAsync.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(
              error: e,
              onRetry: () => ref.invalidate(ordenesProvider(_soloConSaldo)),
            ),
            data: (ordenes) {
              if (ordenes.isEmpty) {
                return EmptyState(
                  titulo: _soloConSaldo
                      ? 'No hay órdenes con saldo pendiente'
                      : 'Sin órdenes registradas',
                  icono: Icons.point_of_sale_outlined,
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: ordenes.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final o = ordenes[i];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                o.numero,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Chip(
                                visualDensity: VisualDensity.compact,
                                label: Text(o.estado),
                              ),
                              const Spacer(),
                              IconButton(
                                tooltip: 'Comprobante (PDF)',
                                onPressed: () => abrirDescarga(context, ref.read(dioProvider), '/comprobantes/${o.id}'),
                                icon: const Icon(Icons.picture_as_pdf_outlined),
                              ),
                              if (o.saldo > 0)
                                FilledButton.icon(
                                  onPressed: () => _cobrar(o),
                                  icon: const Icon(Icons.payments_outlined),
                                  label: Text('Cobrar ${FormatoUtils.quetzales(o.saldo)}'),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          for (final d in o.detalles)
                            Text(
                              '• ${d.descripcion} (${d.cantidad} × ${FormatoUtils.quetzales(d.precioUnitario)})',
                            ),
                          const SizedBox(height: 6),
                          Text(
                            'Total: ${FormatoUtils.quetzales(o.total)} · Pagado: ${FormatoUtils.quetzales(o.pagado)} · Saldo: ${FormatoUtils.quetzales(o.saldo)}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

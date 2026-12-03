import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/utils/descargas.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/portal_repository.dart';

/// P21 · Portal del paciente: historial de órdenes y pagos.
class MisOrdenesPage extends ConsumerWidget {
  const MisOrdenesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordenesAsync = ref.watch(portalMisOrdenesProvider);

    return ordenesAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(portalMisOrdenesProvider),
      ),
      data: (ordenes) {
        if (ordenes.isEmpty) {
          return const EmptyState(
            titulo: 'Aún no tienes órdenes registradas',
            icono: Icons.receipt_long_outlined,
          );
        }
        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(portalMisOrdenesProvider),
          child: ListView.separated(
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
                            tooltip: 'Descargar comprobante (PDF)',
                            onPressed: () => abrirDescarga(context, ref.read(dioProvider), '/comprobantes/${o.id}'),
                            icon: const Icon(Icons.picture_as_pdf_outlined),
                          ),
                          if (o.saldo > 0 && o.estado == 'ABIERTA')
                            FilledButton(
                              onPressed: () => context.go(
                                '/portal/checkout/${o.id}',
                                extra: {
                                  'total': o.saldo,
                                  'numero': o.numero,
                                },
                              ),
                              child: Text('Pagar ${FormatoUtils.quetzales(o.saldo)}'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final d in o.detalles)
                        Text(
                          '• ${d.descripcion}: ${FormatoUtils.quetzales(d.precioUnitario)}',
                        ),
                      const SizedBox(height: 6),
                      Text(
                        'Total: ${FormatoUtils.quetzales(o.total)} · Pagado: ${FormatoUtils.quetzales(o.pagado)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/pacientes_repository.dart';

/// P05 · Lista y búsqueda de pacientes.
class PacientesPage extends ConsumerStatefulWidget {
  const PacientesPage({super.key});

  @override
  ConsumerState<PacientesPage> createState() => _PacientesPageState();
}

class _PacientesPageState extends ConsumerState<PacientesPage> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _nuevoPaciente() async {
    final nombresCtrl = TextEditingController();
    final apellidosCtrl = TextEditingController();
    final telCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final diagCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Registrar paciente'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nombresCtrl,
                  decoration: const InputDecoration(labelText: 'Nombres *'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: apellidosCtrl,
                  decoration: const InputDecoration(labelText: 'Apellidos *'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: telCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Teléfono *'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Correo (opcional)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: diagCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Diagnóstico de referencia (opcional)',
                  ),
                ),
              ],
            ),
          ),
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

    if (ok == true &&
        nombresCtrl.text.trim().isNotEmpty &&
        apellidosCtrl.text.trim().isNotEmpty &&
        telCtrl.text.trim().isNotEmpty) {
      try {
        final creado = await ref.read(pacientesRepositoryProvider).crear(
              nombres: nombresCtrl.text.trim(),
              apellidos: apellidosCtrl.text.trim(),
              telefono: telCtrl.text.trim(),
              email: emailCtrl.text.trim(),
              diagnosticoReferencia: diagCtrl.text.trim(),
            );
        ref.invalidate(pacientesListaProvider(_query));
        if (mounted) {
          context.go('/pacientes/${creado.id}');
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
    final pacientesAsync = ref.watch(pacientesListaProvider(_query));
    final usuario = ref.watch(authControllerProvider).usuario;

    return Column(
      children: [
        Material(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    onSubmitted: (v) => setState(() => _query = v.trim()),
                    decoration: InputDecoration(
                      hintText: 'Buscar por nombre, teléfono, documento o código...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchCtrl.clear();
                                setState(() => _query = '');
                              },
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: () =>
                      setState(() => _query = _searchCtrl.text.trim()),
                  child: const Text('Buscar'),
                ),
                if (usuario?.esPersonalClinica == true) ...[
                  const SizedBox(width: 10),
                  FilledButton.icon(
                    onPressed: _nuevoPaciente,
                    icon: const Icon(Icons.person_add),
                    label: const Text('Nuevo paciente'),
                  ),
                ],
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: pacientesAsync.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(
              error: e,
              onRetry: () => ref.invalidate(pacientesListaProvider(_query)),
            ),
            data: (lista) {
              if (lista.isEmpty) {
                return const EmptyState(
                  titulo: 'No se encontraron pacientes',
                  subtitulo: 'Prueba con otro criterio de búsqueda.',
                  icono: Icons.people_outline,
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: lista.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final p = lista[i];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(p.nombres.isNotEmpty ? p.nombres[0] : 'P'),
                      ),
                      title: Text(p.nombreCompleto),
                      subtitle: Text(
                        '${p.codigoExpediente} · ${p.telefonoPrincipal ?? "Sin teléfono"}',
                      ),
                      trailing: Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (p.alertaInasistencia)
                            Chip(
                              backgroundColor:
                                  Colors.orange.withValues(alpha: 0.16),
                              label: Text('⚠ ${p.noShows90d} no-shows'),
                            ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                      onTap: () => context.go('/pacientes/${p.id}'),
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

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/utils/etiquetas.dart';
import '../data/usuarios_repository.dart';

/// P13 · Gestión de usuarios y roles (solo ADMIN).
class UsuariosPage extends ConsumerWidget {
  const UsuariosPage({super.key});

  Future<void> _crearUsuario(BuildContext context, WidgetRef ref) async {
    final nombresCtrl = TextEditingController();
    final apellidosCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    String rol = 'RECEPCION';

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Nuevo usuario'),
          content: SizedBox(
            width: 400,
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
                    controller: emailCtrl,
                    decoration: const InputDecoration(labelText: 'Correo *'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: passCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Contraseña (mín. 8) *',
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: rol,
                    decoration: const InputDecoration(labelText: 'Rol'),
                    items: const [
                      DropdownMenuItem(value: 'ADMIN', child: Text('Administrador')),
                      DropdownMenuItem(value: 'RECEPCION', child: Text('Recepción')),
                      DropdownMenuItem(
                        value: 'FISIOTERAPEUTA',
                        child: Text('Fisioterapeuta'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => rol = v);
                    },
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
              child: const Text('Crear'),
            ),
          ],
        ),
      ),
    );

    if (ok == true &&
        nombresCtrl.text.trim().isNotEmpty &&
        emailCtrl.text.trim().isNotEmpty &&
        passCtrl.text.length >= 8) {
      try {
        await ref.read(usuariosRepositoryProvider).crear(
              nombres: nombresCtrl.text.trim(),
              apellidos: apellidosCtrl.text.trim(),
              email: emailCtrl.text.trim(),
              password: passCtrl.text,
              roles: [rol],
              fisioterapeuta: rol == 'FISIOTERAPEUTA'
                  ? {'atiendeDomicilio': false, 'aceptaReservaOnline': true}
                  : null,
            );
        ref.invalidate(usuariosListaProvider);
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
    final usuariosAsync = ref.watch(usuariosListaProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _crearUsuario(context, ref),
        icon: const Icon(Icons.person_add),
        label: const Text('Nuevo usuario'),
      ),
      body: usuariosAsync.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(usuariosListaProvider),
        ),
        data: (usuarios) {
          if (usuarios.isEmpty) {
            return const EmptyState(titulo: 'Sin usuarios registrados');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: usuarios.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final u = usuarios[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(u.nombre.isNotEmpty ? u.nombre[0] : 'U'),
                  ),
                  title: Text(u.nombre),
                  subtitle: Text('${u.email} · ${Etiquetas.roles(u.roles)}'),
                  // QA D-01: el interruptor dice qué hace y pide confirmación
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(u.activo ? 'Activo' : 'Inactivo',
                          style: TextStyle(color: u.activo ? Colors.green.shade700 : Colors.grey.shade600, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 6),
                      Switch(
                        value: u.activo,
                        onChanged: (val) async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text(val ? '¿Activar a ${u.nombre}?' : '¿Desactivar a ${u.nombre}?'),
                              content: Text(val
                                  ? 'Podrá volver a iniciar sesión.'
                                  : 'No podrá iniciar sesión y se cerrarán sus sesiones abiertas. Sus datos y su historial se conservan.'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
                                FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(val ? 'Activar' : 'Desactivar')),
                              ],
                            ),
                          );
                          if (ok != true) return;
                          await ref.read(usuariosRepositoryProvider).actualizar(u.id, activo: val);
                          ref.invalidate(usuariosListaProvider);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

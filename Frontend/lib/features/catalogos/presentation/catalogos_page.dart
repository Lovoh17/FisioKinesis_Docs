import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/catalogos_repository.dart';
import '../domain/catalogos.dart';

/// P12 · Catálogos, precios con vigencia y feriados (solo ADMIN).
class CatalogosPage extends ConsumerWidget {
  const CatalogosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catAsync = ref.watch(catalogosProvider);
    final feriadosAsync = ref.watch(feriadosProvider);

    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const Material(
            color: Colors.white,
            child: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.medical_services_outlined), text: 'Servicios y precios'),
                Tab(icon: Icon(Icons.event_busy_outlined), text: 'Feriados'),
                Tab(icon: Icon(Icons.list_alt_outlined), text: 'Consultorios y técnicas'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                catAsync.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(
                    error: e,
                    onRetry: () => ref.invalidate(catalogosProvider),
                  ),
                  data: (cat) => _ServiciosTab(servicios: cat.servicios),
                ),
                feriadosAsync.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(
                    error: e,
                    onRetry: () => ref.invalidate(feriadosProvider),
                  ),
                  data: (feriados) => _FeriadosTab(feriados: feriados),
                ),
                catAsync.when(
                  loading: () => const LoadingView(),
                  error: (e, _) => ErrorView(
                    error: e,
                    onRetry: () => ref.invalidate(catalogosProvider),
                  ),
                  data: (cat) => _ConsultoriosTecnicasTab(catalogos: cat),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiciosTab extends ConsumerWidget {
  const _ServiciosTab({required this.servicios});

  final List<ServicioItem> servicios;

  Future<void> _editarPrecio(
    BuildContext context,
    WidgetRef ref,
    ServicioItem servicio,
  ) async {
    String modalidad = servicio.precios.keys.isNotEmpty
        ? servicio.precios.keys.first
        : 'CLINICA';
    final precioCtrl = TextEditingController(
      text: (servicio.precios[modalidad] ?? 250).toStringAsFixed(2),
    );
    final fechaCtrl = TextEditingController(text: FechaUtils.hoyGuatemalaYmd());

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text('Nuevo precio · ${servicio.nombre}'),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: modalidad,
                  decoration: const InputDecoration(labelText: 'Modalidad'),
                  items: const [
                    DropdownMenuItem(value: 'CLINICA', child: Text('Clínica')),
                    DropdownMenuItem(value: 'DOMICILIO', child: Text('Domicilio')),
                    DropdownMenuItem(value: 'HOSPITAL', child: Text('Hospital')),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setState(() {
                        modalidad = v;
                        if (servicio.precios.containsKey(v)) {
                          precioCtrl.text = servicio.precios[v]!.toStringAsFixed(2);
                        }
                      });
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: precioCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Precio (Q)'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: fechaCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Vigente desde (YYYY-MM-DD)',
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
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && context.mounted) {
      final precio = double.tryParse(precioCtrl.text.trim());
      if (precio == null || precio < 0) return;
      try {
        await ref.read(catalogosRepositoryProvider).registrarPrecio(
              servicioId: servicio.id,
              modalidad: modalidad,
              precio: precio,
              vigenteDesde: fechaCtrl.text.trim(),
            );
        ref.invalidate(catalogosProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Precio actualizado con vigencia')),
          );
        }
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.mensajeDetallado)),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (servicios.isEmpty) {
      return const EmptyState(titulo: 'No hay servicios configurados');
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: servicios.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final s = servicios[i];
        return Card(
          child: ListTile(
            title: Text('${s.nombre} (${FormatoUtils.duracion(s.duracionMin)})'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (s.descripcion != null) Text(s.descripcion!),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final entry in s.precios.entries)
                      Chip(
                        label: Text(
                          '${entry.key}: ${FormatoUtils.quetzales(entry.value)}',
                        ),
                      ),
                    if (s.reservableOnline)
                      const Chip(label: Text('Portal en línea')),
                  ],
                ),
              ],
            ),
            trailing: OutlinedButton.icon(
              onPressed: () => _editarPrecio(context, ref, s),
              icon: const Icon(Icons.price_change_outlined),
              label: const Text('Nuevo precio'),
            ),
          ),
        );
      },
    );
  }
}

class _FeriadosTab extends ConsumerWidget {
  const _FeriadosTab({required this.feriados});

  final List<FeriadoItem> feriados;

  Future<void> _agregar(BuildContext context, WidgetRef ref) async {
    final fechaCtrl = TextEditingController(text: FechaUtils.hoyGuatemalaYmd());
    final nombreCtrl = TextEditingController();
    bool cierra = true;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Nuevo feriado'),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: fechaCtrl,
                  decoration: const InputDecoration(labelText: 'Fecha (YYYY-MM-DD)'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nombreCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre del feriado'),
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  value: cierra,
                  onChanged: (v) => setState(() => cierra = v ?? true),
                  title: const Text('Cierra la clínica'),
                  contentPadding: EdgeInsets.zero,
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
              child: const Text('Agregar'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && context.mounted && nombreCtrl.text.trim().isNotEmpty) {
      try {
        await ref.read(catalogosRepositoryProvider).crearFeriado(
              fecha: fechaCtrl.text.trim(),
              nombre: nombreCtrl.text.trim(),
              cierraClinica: cierra,
            );
        ref.invalidate(feriadosProvider);
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.mensajeDetallado)),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _agregar(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Agregar feriado'),
      ),
      body: feriados.isEmpty
          ? const EmptyState(titulo: 'Sin feriados registrados')
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: feriados.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final f = feriados[i];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.event_busy),
                    title: Text(f.nombre),
                    subtitle: Text(
                      '${f.fecha} · ${f.cierraClinica ? "Clínica cerrada" : "Horario especial"}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        await ref
                            .read(catalogosRepositoryProvider)
                            .eliminarFeriado(f.fecha);
                        ref.invalidate(feriadosProvider);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _ConsultoriosTecnicasTab extends StatelessWidget {
  const _ConsultoriosTecnicasTab({required this.catalogos});

  final CatalogosData catalogos;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Consultorios', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in catalogos.consultorios)
              Chip(label: Text('${c.codigo} · ${c.nombre}')),
          ],
        ),
        const SizedBox(height: 20),
        Text('Especialidades', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final e in catalogos.especialidades) Chip(label: Text(e.nombre)),
          ],
        ),
        const SizedBox(height: 20),
        Text('Técnicas clínicas', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in catalogos.tecnicas) Chip(label: Text(t.nombre)),
          ],
        ),
        const SizedBox(height: 20),
        Text('Métodos de pago', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in catalogos.metodosPago) Chip(label: Text(m.nombre)),
          ],
        ),
      ],
    );
  }
}

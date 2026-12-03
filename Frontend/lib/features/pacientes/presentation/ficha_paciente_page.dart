import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/estado_cita_badge.dart';
import '../../../core/widgets/loading_view.dart';
import '../../atencion/data/atencion_repository.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/pacientes_repository.dart';
import '../domain/paciente.dart';

/// P06 · Ficha del paciente con pestañas según rol (RNF-08: recepción no ve datos clínicos).
class FichaPacientePage extends ConsumerWidget {
  const FichaPacientePage({super.key, required this.pacienteId});

  final int pacienteId;

  Future<void> _agregarCondicion(BuildContext context, WidgetRef ref) async {
    String tipo = 'ALERGIA';
    final descCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Agregar condición clínica'),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: tipo,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                  items: const [
                    DropdownMenuItem(value: 'ALERGIA', child: Text('Alergia')),
                    DropdownMenuItem(value: 'CIRUGIA', child: Text('Cirugía')),
                    DropdownMenuItem(
                      value: 'ENFERMEDAD_CRONICA',
                      child: Text('Enfermedad crónica'),
                    ),
                    DropdownMenuItem(value: 'MEDICAMENTO', child: Text('Medicamento')),
                    DropdownMenuItem(value: 'LESION_PREVIA', child: Text('Lesión previa')),
                    DropdownMenuItem(value: 'OTRO', child: Text('Otro')),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => tipo = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(labelText: 'Descripción *'),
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

    if (ok == true && descCtrl.text.trim().isNotEmpty) {
      try {
        await ref.read(pacientesRepositoryProvider).agregarCondicion(
              pacienteId: pacienteId,
              tipo: tipo,
              descripcion: descCtrl.text.trim(),
            );
        ref.invalidate(pacienteDetalleProvider(pacienteId));
      } on ApiException catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
        }
      }
    }
  }

  Future<void> _crearPlan(BuildContext context, WidgetRef ref) async {
    final diagCtrl = TextEditingController();
    final objCtrl = TextEditingController();
    final sesCtrl = TextEditingController(text: '10');

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nuevo plan de tratamiento'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: diagCtrl,
                decoration: const InputDecoration(labelText: 'Diagnóstico *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: objCtrl,
                decoration: const InputDecoration(labelText: 'Objetivo terapéutico'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: sesCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Sesiones prescritas *'),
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
            child: const Text('Crear plan'),
          ),
        ],
      ),
    );

    if (ok == true && diagCtrl.text.trim().isNotEmpty) {
      final sesiones = int.tryParse(sesCtrl.text.trim()) ?? 10;
      try {
        final plan = await ref.read(atencionRepositoryProvider).crearPlan(
              pacienteId: pacienteId,
              diagnostico: diagCtrl.text.trim(),
              objetivo: objCtrl.text.trim(),
              sesionesPrescritas: sesiones,
            );
        if (context.mounted) context.go('/planes/${plan.id}');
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
    final pacAsync = ref.watch(pacienteDetalleProvider(pacienteId));
    final usuario = ref.watch(authControllerProvider).usuario;
    final puedeVerClinico =
        usuario != null && (usuario.esAdmin || usuario.esFisio);

    return pacAsync.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(pacienteDetalleProvider(pacienteId)),
      ),
      data: (p) {
        return DefaultTabController(
          length: puedeVerClinico ? 3 : 2,
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.go('/pacientes'),
              ),
              title: Text('${p.nombreCompleto} · ${p.codigoExpediente}'),
              actions: [
                if (p.telefonoPrincipal != null)
                  IconButton(
                    tooltip: 'Llamar',
                    icon: const Icon(Icons.call_outlined),
                    onPressed: () => launchUrl(
                      Uri.parse('tel:${p.telefonoPrincipal}'),
                    ),
                  ),
                if (usuario?.esFisio == true)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: FilledButton.tonalIcon(
                      onPressed: () => _crearPlan(context, ref),
                      icon: const Icon(Icons.assignment_add),
                      label: const Text('Nuevo plan'),
                    ),
                  ),
              ],
              bottom: TabBar(
                tabs: [
                  const Tab(text: 'Datos generales'),
                  if (puedeVerClinico) const Tab(text: 'Antecedentes clínicos'),
                  const Tab(text: 'Citas'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                _DatosTab(paciente: p),
                if (puedeVerClinico)
                  _ClinicoTab(
                    paciente: p,
                    onAgregarCondicion: () => _agregarCondicion(context, ref),
                  ),
                _CitasPacienteTab(citas: p.citas),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DatosTab extends StatelessWidget {
  const _DatosTab({required this.paciente});

  final Paciente paciente;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        if (paciente.alertaInasistencia)
          Card(
            color: Colors.orange.withValues(alpha: 0.14),
            child: ListTile(
              leading: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
              title: Text('Alerta de inasistencias: ${paciente.noShows90d} no-shows en 90 días'),
              subtitle: const Text('Se recomienda solicitar confirmación o prepago.'),
            ),
          ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Identificación y contacto',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                Text('Expediente: ${paciente.codigoExpediente}'),
                if (paciente.fechaNacimiento != null)
                  Text('Nacimiento: ${paciente.fechaNacimiento}'),
                if (paciente.numeroDocumento != null)
                  Text('Documento: ${paciente.tipoDocumento ?? ""} ${paciente.numeroDocumento}'),
                const SizedBox(height: 10),
                for (final c in paciente.contactos)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      c.tipo == 'EMAIL' ? Icons.email_outlined : Icons.phone_outlined,
                    ),
                    title: Text(c.valor),
                    subtitle: Text(
                      '${c.tipo}${c.esWhatsapp ? " · WhatsApp" : ""}',
                    ),
                  ),
                if (paciente.direcciones.isNotEmpty) ...[
                  const Divider(),
                  Text('Direcciones', style: Theme.of(context).textTheme.titleSmall),
                  for (final d in paciente.direcciones)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.location_on_outlined),
                      title: Text(d.linea1),
                      subtitle: d.zona != null ? Text('Zona ${d.zona}') : null,
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ClinicoTab extends StatelessWidget {
  const _ClinicoTab({
    required this.paciente,
    required this.onAgregarCondicion,
  });

  final Paciente paciente;
  final VoidCallback onAgregarCondicion;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Referencia clínica',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('Médico referente: ${paciente.medicoReferente ?? "No registrado"}'),
                Text('Diagnóstico: ${paciente.diagnosticoReferencia ?? "No registrado"}'),
                if (paciente.observaciones != null)
                  Text('Observaciones: ${paciente.observaciones}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Antecedentes y alergias',
                        style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    FilledButton.tonalIcon(
                      onPressed: onAgregarCondicion,
                      icon: const Icon(Icons.add),
                      label: const Text('Agregar'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (paciente.condiciones.isEmpty)
                  const Text('Sin condiciones registradas.')
                else
                  for (final cond in paciente.condiciones)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.medical_information_outlined),
                      title: Text(cond.descripcion),
                      subtitle: Text(cond.tipo),
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CitasPacienteTab extends StatelessWidget {
  const _CitasPacienteTab({required this.citas});

  final List<CitaResumenPaciente> citas;

  @override
  Widget build(BuildContext context) {
    if (citas.isEmpty) {
      return const EmptyState(titulo: 'El paciente aún no tiene citas');
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: citas.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final c = citas[i];
        final dt = FechaUtils.parseUtc(c.inicio);
        return Card(
          child: ListTile(
            title: Text('${c.servicio} · ${c.fisioterapeuta}'),
            subtitle: dt != null ? Text(FechaUtils.formatFechaHora(dt)) : null,
            trailing: EstadoCitaBadge(estadoCodigo: c.estado, compact: true),
            onTap: () => context.go('/citas/${c.id}'),
          ),
        );
      },
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/estado_cita_style.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/estado_cita_badge.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../../core/utils/etiquetas.dart';
import '../data/agenda_repository.dart';

/// P07 · Mi agenda de hoy (para fisioterapeutas en móvil/tablet).
class MiAgendaPage extends ConsumerStatefulWidget {
  const MiAgendaPage({super.key});

  @override
  ConsumerState<MiAgendaPage> createState() => _MiAgendaPageState();
}

class _MiAgendaPageState extends ConsumerState<MiAgendaPage> {
  String _fecha = FechaUtils.hoyGuatemalaYmd();

  @override
  Widget build(BuildContext context) {
    // Siempre las citas propias: un fisio que también es admin recibiría toda la clínica
    final fisioId = ref.watch(authControllerProvider).usuario?.fisioterapeutaId;
    final query = AgendaQuery(desde: _fecha, hasta: _fecha, fisioterapeutaId: fisioId);
    final calAsync = ref.watch(calendarioProvider(query));

    return Column(
      children: [
        Material(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Text(
                  'Mis citas · ${FechaUtils.formatFechaLarga(DateTime.parse(_fecha))}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.parse(_fecha),
                      firstDate: DateTime(2025),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() => _fecha = FechaUtils.formatYmd(picked));
                    }
                  },
                  icon: const Icon(Icons.calendar_today_outlined, size: 18),
                  label: const Text('Cambiar fecha'),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: calAsync.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(
              error: e,
              onRetry: () => ref.invalidate(calendarioProvider(query)),
            ),
            data: (cal) {
              if (cal.citas.isEmpty) {
                return const EmptyState(
                  titulo: 'No tienes citas para esta fecha',
                  icono: Icons.event_available_outlined,
                );
              }
              return RefreshIndicator(
                onRefresh: () async =>
                    ref.invalidate(calendarioProvider(query)),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cal.citas.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (_, i) {
                    final c = cal.citas[i];
                    final ini = FechaUtils.parseUtc(c.inicio)!;
                    final fin = FechaUtils.parseUtc(c.fin)!;
                    final estado = EstadoCita.fromCodigo(c.estado);
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(14),
                        leading: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              FechaUtils.formatHora(ini),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              FechaUtils.formatHora(fin),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                c.paciente,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            EstadoCitaBadge(estadoCodigo: c.estado, compact: true),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text('${c.servicio} · ${Etiquetas.modalidad(c.modalidad)}'),
                        ),
                        trailing: estado.puedeIniciar || estado == EstadoCita.enCurso
                            ? FilledButton.icon(
                                onPressed: () =>
                                    context.go('/citas/${c.id}/atencion'),
                                icon: Icon(
                                  estado == EstadoCita.enCurso
                                      ? Icons.edit_note
                                      : Icons.play_arrow,
                                ),
                                label: Text(
                                  estado == EstadoCita.enCurso
                                      ? 'Continuar'
                                      : 'Atender',
                                ),
                              )
                            : const Icon(Icons.chevron_right),
                        onTap: () => context.go('/citas/${c.id}'),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

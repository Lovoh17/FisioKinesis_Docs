import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/notificaciones_controller.dart';

/// Campana con contador de no leídas y panel desplegable. Muestra un aviso flotante
/// cuando llega una notificación nueva en tiempo real.
class CampanaAvisos extends ConsumerStatefulWidget {
  const CampanaAvisos({super.key});

  @override
  ConsumerState<CampanaAvisos> createState() => _CampanaAvisosState();
}

class _CampanaAvisosState extends ConsumerState<CampanaAvisos> {
  final _menu = MenuController();

  static IconData icono(String tipo) => switch (tipo) {
        'CITA_CREADA' || 'CITA_ASIGNADA' || 'RESERVA_PORTAL' => Icons.event_available_outlined,
        'CITA_CANCELADA' => Icons.event_busy_outlined,
        'CITA_REPROGRAMADA' => Icons.update_rounded,
        'CITA_CONFIRMADA' => Icons.verified_outlined,
        'PAGO_APROBADO' => Icons.payments_outlined,
        'RECORDATORIO' => Icons.alarm_rounded,
        _ => Icons.notifications_none_rounded,
      };

  void _abrir(Aviso a) {
    ref.read(avisosProvider.notifier).marcarLeida(a.id);
    _menu.close();
    if (a.citaId == null) return;
    final u = ref.read(authControllerProvider).usuario;
    context.go(u != null && u.esPaciente && !u.esClinica ? '/portal/citas' : '/citas/${a.citaId}');
  }

  @override
  Widget build(BuildContext context) {
    final st = ref.watch(avisosProvider);
    final tt = Theme.of(context).textTheme;

    ref.listen<AvisosState>(avisosProvider, (prev, next) {
      final nuevo = next.ultimoNuevo;
      if (nuevo != null && nuevo.id != prev?.ultimoNuevo?.id) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(
          content: Row(children: [
            Icon(icono(nuevo.tipo), color: Colors.white, size: 18),
            const SizedBox(width: 10),
            Expanded(child: Text('${nuevo.titulo}: ${nuevo.mensaje}', maxLines: 2, overflow: TextOverflow.ellipsis)),
          ]),
          action: nuevo.citaId != null ? SnackBarAction(label: 'Ver', textColor: Marca.azulCielo, onPressed: () => _abrir(nuevo)) : null,
          duration: const Duration(seconds: 5),
        ));
        ref.read(avisosProvider.notifier).limpiarNuevo();
      }
    });

    return MenuAnchor(
      controller: _menu,
      alignmentOffset: const Offset(-300, 6),
      style: MenuStyle(
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: Marca.borde))),
        elevation: const WidgetStatePropertyAll(6),
      ),
      menuChildren: [
        SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                child: Row(children: [
                  Expanded(child: Text('Notificaciones', style: tt.titleMedium)),
                  Tooltip(
                    message: st.conectado ? 'En tiempo real' : 'Actualización cada minuto',
                    child: Icon(Icons.circle, size: 9, color: st.conectado ? Marca.exito : Marca.grisClaro),
                  ),
                  const SizedBox(width: 6),
                  TextButton(
                    onPressed: st.noLeidas == 0 ? null : () => ref.read(avisosProvider.notifier).marcarTodas(),
                    child: const Text('Marcar todo leído'),
                  ),
                ]),
              ),
              const Divider(),
              if (st.avisos.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(children: [
                    const Icon(Icons.notifications_none_rounded, size: 32, color: Marca.grisClaro),
                    const SizedBox(height: 8),
                    Text('No tiene notificaciones', style: tt.bodySmall),
                  ]),
                )
              else
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 420),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: st.avisos.length,
                    separatorBuilder: (_, _) => const Divider(),
                    itemBuilder: (_, i) {
                      final a = st.avisos[i];
                      return InkWell(
                        onTap: () => _abrir(a),
                        child: Container(
                          color: a.leida ? Colors.transparent : Marca.azulTenue.withValues(alpha: 0.6),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Marca.borde)),
                                child: Icon(icono(a.tipo), size: 16, color: Marca.azul),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(a.titulo, style: tt.labelLarge),
                                    const SizedBox(height: 2),
                                    Text(a.mensaje, style: tt.bodySmall, maxLines: 3, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 4),
                                    Row(children: [
                                      if (a.fecha != null)
                                        Text(FechaUtils.formatFechaHora(FechaUtils.parseUtc(a.fecha)!),
                                            style: tt.labelSmall?.copyWith(color: Marca.grisClaro)),
                                      const Spacer(),
                                      // QA D-04: cada aviso lleva a su cita
                                      if (a.citaId != null)
                                        Text('Ver cita →', style: tt.labelSmall?.copyWith(color: Marca.azul, fontWeight: FontWeight.w600)),
                                    ]),
                                  ],
                                ),
                              ),
                              if (!a.leida)
                                Container(width: 8, height: 8, margin: const EdgeInsets.only(top: 6),
                                    decoration: const BoxDecoration(color: Marca.magenta, shape: BoxShape.circle)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
      builder: (context, controller, _) => IconButton(
        tooltip: 'Notificaciones',
        onPressed: () {
          if (controller.isOpen) {
            controller.close();
          } else {
            ref.read(avisosProvider.notifier).recargar();
            controller.open();
          }
        },
        icon: Badge(
          isLabelVisible: st.noLeidas > 0,
          backgroundColor: Marca.magenta,
          label: Text(st.noLeidas > 99 ? '99+' : '${st.noLeidas}'),
          child: const Icon(Icons.notifications_none_rounded),
        ),
      ),
    );
  }
}

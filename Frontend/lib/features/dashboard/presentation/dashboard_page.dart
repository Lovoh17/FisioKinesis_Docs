import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/estado_cita_style.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../../../core/widgets/brand.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/estado_cita_badge.dart';
import '../../../core/widgets/loading_view.dart';
import '../../auth/presentation/auth_controller.dart';
import '../data/dashboard_repository.dart';
import '../domain/dashboard_resumen.dart';
import '../../citas/domain/cita.dart';

/// P17 · Dashboard por rol (Admin, Recepción, Fisioterapeuta).
class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  String _fecha = FechaUtils.hoyGuatemalaYmd();

  String _saludo() {
    final h = FechaUtils.ahoraGuatemala().hour;
    if (h < 12) return 'Buenos días';
    if (h < 19) return 'Buenas tardes';
    return 'Buenas noches';
  }

  Future<void> _elegirFecha() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(_fecha),
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _fecha = FechaUtils.formatYmd(picked));
  }

  @override
  Widget build(BuildContext context) {
    final usuario = ref.watch(authControllerProvider).usuario;
    final asyncResumen = ref.watch(dashboardResumenProvider(_fecha));
    final nombre = (usuario?.nombre ?? '').split(' ').first;
    final fechaTexto = FechaUtils.formatFechaLarga(DateTime.parse(_fecha));

    final header = PageHeader(
      titulo: '${_saludo()}${nombre.isEmpty ? '' : ', $nombre'}',
      subtitulo: 'Resumen del $fechaTexto',
      acciones: [
        OutlinedButton.icon(
          onPressed: _elegirFecha,
          icon: const Icon(Icons.calendar_today_outlined, size: 16),
          label: const Text('Cambiar fecha'),
        ),
        if (usuario?.esPersonalClinica == true)
          FilledButton.icon(
            onPressed: () => context.go('/citas/nueva'),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Nueva cita'),
          ),
      ],
    );

    return asyncResumen.when(
      loading: () => const LoadingView(mensaje: 'Cargando indicadores…'),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(dashboardResumenProvider(_fecha))),
      data: (r) => PageBody(
        onRefresh: () async => ref.invalidate(dashboardResumenProvider(_fecha)),
        children: [
          header,
          const SizedBox(height: 24),
          _Kpis(resumen: r),
          const SizedBox(height: 20),
          if (r.porCerrar.isNotEmpty) ...[
            _ProximasCitas(
              resumen: r,
              titulo: 'Citas pasadas sin cerrar (${r.porCerrarTotal})',
              subtitulo: 'Ya terminaron y siguen como programadas. Márquelas como completadas o "No asistió".',
              citas: r.porCerrar,
              alerta: true,
            ),
            const SizedBox(height: 20),
          ],
          if (r.misCitasHoy != null) ...[
            _ProximasCitas(
              resumen: r,
              titulo: 'Mis citas de hoy (${r.misCitasHoy!.length})',
              citas: r.misCitasHoy!,
              accionRuta: '/mi-agenda',
              accionTexto: 'Mi agenda',
              vacio: 'No tiene citas hoy',
            ),
            const SizedBox(height: 20),
          ],
          LayoutBuilder(builder: (_, c) {
            final proximas = _ProximasCitas(resumen: r);
            final lateral = _Lateral(resumen: r);
            if (c.maxWidth >= 900) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Expanded(flex: 3, child: proximas), const SizedBox(width: 20), Expanded(flex: 2, child: lateral)],
              );
            }
            return Column(children: [proximas, const SizedBox(height: 20), lateral]);
          }),
        ],
      ),
    );
  }
}

class _Kpis extends StatelessWidget {
  const _Kpis({required this.resumen});

  final DashboardResumen resumen;

  @override
  Widget build(BuildContext context) {
    final r = resumen;
    final kpis = <Widget>[
      KpiCard(
        titulo: 'Citas del día',
        valor: '${r.citasHoy.total}',
        detalle: '${r.citasHoy.porEstado['COMPLETADA'] ?? 0} completadas',
        icono: Icons.event_available_outlined,
        onTap: () => context.go('/agenda'),
      ),
      KpiCard(
        titulo: 'Ocupación',
        valor: '${r.ocupacion.porcentaje.toStringAsFixed(r.ocupacion.porcentaje % 1 == 0 ? 0 : 1)} %',
        detalle: '${(r.ocupacion.minutosReservados / 60).toStringAsFixed(1)} h de ${(r.ocupacion.minutosDisponibles / 60).toStringAsFixed(1)} h',
        icono: Icons.donut_large_rounded,
        color: Marca.azulCielo,
      ),
      KpiCard(
        titulo: 'Inasistencia · 30 días',
        valor: '${r.noShow30d.tasa.toStringAsFixed(r.noShow30d.tasa % 1 == 0 ? 0 : 1)} %',
        detalle: '${r.noShow30d.noShows} de ${r.noShow30d.completadas + r.noShow30d.noShows} citas',
        icono: Icons.person_off_outlined,
        color: Marca.magenta,
      ),
      if (r.ingresos != null)
        KpiCard(
          titulo: 'Ingresos del día',
          valor: FormatoUtils.quetzales(r.ingresos!.hoy),
          detalle: 'Mes: ${FormatoUtils.quetzales(r.ingresos!.mes)}',
          icono: Icons.payments_outlined,
          color: Marca.limaProfundo,
        ),
      if (r.porCobrar != null)
        KpiCard(
          titulo: 'Por cobrar',
          valor: FormatoUtils.quetzales(r.porCobrar!),
          detalle: 'Órdenes con saldo',
          icono: Icons.account_balance_wallet_outlined,
          color: Marca.aviso,
          onTap: () => context.go('/caja'),
        ),
    ];

    return LayoutBuilder(builder: (_, c) {
      final cols = c.maxWidth >= 900 ? kpis.length : (c.maxWidth >= 600 ? 3 : 2);
      const alto = 128.0;
      final anchoTarjeta = (c.maxWidth - 14 * (cols - 1)) / cols;
      return GridView.count(
        crossAxisCount: cols,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: anchoTarjeta / alto,
        children: kpis,
      );
    });
  }
}

class _ProximasCitas extends StatelessWidget {
  const _ProximasCitas({
    required this.resumen,
    this.titulo = 'Próximas citas',
    this.subtitulo,
    this.citas,
    this.alerta = false,
    this.accionRuta = '/agenda',
    this.accionTexto = 'Ver agenda',
    this.vacio = 'No hay citas próximas',
  });

  final DashboardResumen resumen;
  final String titulo;
  final String? subtitulo;
  final List<Cita>? citas;
  final bool alerta;
  final String accionRuta;
  final String accionTexto;
  final String vacio;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final lista = citas ?? resumen.proximasCitas;
    return SectionCard(
      titulo: titulo,
      accion: TextButton(onPressed: () => context.go(accionRuta), child: Text(accionTexto)),
      child: lista.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: EmptyState(titulo: vacio, subtitulo: 'Las nuevas reservas aparecerán aquí.', icono: Icons.event_available_outlined),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (subtitulo != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: alerta ? const Color(0xFFFFF4E5) : Marca.fondo,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(children: [
                      Icon(alerta ? Icons.warning_amber_rounded : Icons.info_outline, size: 18, color: alerta ? Marca.aviso : Marca.gris),
                      const SizedBox(width: 8),
                      Expanded(child: Text(subtitulo!, style: tt.bodySmall)),
                    ]),
                  ),
                for (final (i, cita) in lista.indexed) ...[
                  if (i > 0) const Divider(),
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => context.go('/citas/${cita.id}'),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 58,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(color: Marca.azulTenue, borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              children: [
                                Text(FechaUtils.formatHora(FechaUtils.parseUtc(cita.inicio)!),
                                    style: tt.titleSmall?.copyWith(color: Marca.azulProfundo)),
                                Text(_fechaCorta(cita.inicio), style: tt.labelSmall?.copyWith(color: Marca.azul)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(cita.paciente, style: tt.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 2),
                                Text('${cita.servicio} · ${cita.fisioterapeuta}',
                                    style: tt.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          EstadoCitaBadge(estadoCodigo: cita.estado, compact: true),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  static String _fechaCorta(String iso) {
    final gt = FechaUtils.aGuatemala(FechaUtils.parseUtc(iso)!);
    final hoy = FechaUtils.ahoraGuatemala();
    if (gt.year == hoy.year && gt.month == hoy.month && gt.day == hoy.day) return 'Hoy';
    return '${gt.day.toString().padLeft(2, '0')}/${gt.month.toString().padLeft(2, '0')}';
  }
}

class _Lateral extends StatelessWidget {
  const _Lateral({required this.resumen});

  final DashboardResumen resumen;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final a = resumen.alertas;
    final canal = resumen.reservasPorCanal30d;
    final estados = resumen.citasHoy.porEstado.entries.where((e) => e.value > 0).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          titulo: 'Estado de las citas del día',
          child: estados.isEmpty
              ? Text('Sin citas en esta fecha.', style: tt.bodySmall)
              : Column(
                  children: [
                    for (final e in estados)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            Container(width: 8, height: 8, decoration: BoxDecoration(color: EstadoCita.fromCodigo(e.key).color, shape: BoxShape.circle)),
                            const SizedBox(width: 10),
                            Expanded(child: Text(EstadoCita.fromCodigo(e.key).etiqueta, style: tt.bodyMedium)),
                            Text('${e.value}', style: tt.titleSmall),
                          ],
                        ),
                      ),
                  ],
                ),
        ),
        if (a != null) ...[
          const SizedBox(height: 16),
          SectionCard(
            titulo: 'Alertas',
            child: Column(
              children: [
                _Alerta(icono: Icons.event_busy_outlined, texto: 'Ausencias por aprobar', valor: a.ausenciasPorAprobar, onTap: () => context.go('/personal')),
                _Alerta(icono: Icons.credit_card_off_outlined, texto: 'Pagos en línea rechazados hoy', valor: a.pagosRechazadosHoy),
                _Alerta(icono: Icons.hourglass_bottom_rounded, texto: 'Reservas esperando pago', valor: a.retencionesPendientes),
                _Alerta(icono: Icons.warning_amber_rounded, texto: 'Pacientes con 3+ inasistencias', valor: a.pacientesConInasistencias.length),
              ],
            ),
          ),
        ],
        if (canal != null) ...[
          const SizedBox(height: 16),
          SectionCard(
            titulo: 'Reservas por canal · 30 días',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: SizedBox(
                    height: 10,
                    child: Row(
                      children: [
                        Expanded(flex: canal.portal.clamp(0, 100000) + (canal.portal + canal.recepcion == 0 ? 1 : 0), child: Container(color: Marca.magenta)),
                        Expanded(flex: canal.recepcion.clamp(0, 100000) + (canal.portal + canal.recepcion == 0 ? 1 : 0), child: Container(color: Marca.azulCielo)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Leyenda(color: Marca.magenta, texto: 'Portal · ${canal.portal} (${canal.porcentajePortal.toStringAsFixed(0)} %)'),
                    const Spacer(),
                    _Leyenda(color: Marca.azulCielo, texto: 'Recepción · ${canal.recepcion}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Alerta extends StatelessWidget {
  const _Alerta({required this.icono, required this.texto, required this.valor, this.onTap});

  final IconData icono;
  final String texto;
  final int valor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final activo = valor > 0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icono, size: 18, color: activo ? Marca.aviso : Marca.grisClaro),
            const SizedBox(width: 10),
            Expanded(child: Text(texto, style: TextStyle(color: activo ? Marca.tinta : Marca.gris))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: activo ? const Color(0xFFFFF3E0) : Marca.fondo,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('$valor', style: TextStyle(fontWeight: FontWeight.w700, color: activo ? Marca.aviso : Marca.gris)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Leyenda extends StatelessWidget {
  const _Leyenda({required this.color, required this.texto});

  final Color color;
  final String texto;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 6),
          Text(texto, style: Theme.of(context).textTheme.bodySmall),
        ],
      );
}

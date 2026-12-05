import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/estado_cita_style.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/widgets/empty_state.dart';
import '../../citas/domain/cita.dart';
import '../../../core/utils/etiquetas.dart';
import '../domain/calendario_data.dart';

/// P02 · Vista de día como grilla horaria: columnas por fisioterapeuta, filas por hora.
/// Muestra turnos, descansos, ausencias, citas (con su tiempo de traslado) y huecos libres
/// en los que se puede hacer clic para agendar.
class AgendaGrillaDia extends StatelessWidget {
  const AgendaGrillaDia({super.key, required this.cal, required this.fecha, this.puedeAgendar = true});

  final CalendarioData cal;
  final DateTime fecha; // fecha local de Guatemala
  final bool puedeAgendar;

  static const double _pxMin = 1.25; // 75 px por hora
  static const double _gutter = 60;
  static const int _pasoLibre = 30;

  static int _min(String hhmmss) {
    final p = hhmmss.split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }

  static int _minLocal(String isoUtc) {
    final gt = FechaUtils.aGuatemala(FechaUtils.parseUtc(isoUtc)!);
    return gt.hour * 60 + gt.minute;
  }

  static Color _hex(String? hex) {
    if (hex == null || !hex.startsWith('#') || hex.length != 7) return Marca.azul;
    return Color(int.parse('FF${hex.substring(1)}', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final dia = cal.dias.isNotEmpty ? cal.dias.first : null;
    if (dia?.feriado?.cierraClinica == true) {
      return EmptyState(icono: Icons.event_busy_outlined, titulo: 'Feriado: ${dia!.feriado!.nombre}', subtitulo: 'La clínica permanece cerrada.');
    }

    // Rango visible: desde el turno más temprano hasta el más tarde (mínimo 07:00–19:00)
    var desde = 7 * 60;
    var hasta = 19 * 60;
    for (final f in dia?.fisioterapeutas ?? const <CalendarioDiaFisio>[]) {
      for (final b in f.bloques) {
        desde = math.min(desde, _min(b.inicio));
        hasta = math.max(hasta, _min(b.fin));
      }
    }
    for (final c in cal.citas) {
      desde = math.min(desde, _minLocal(c.bloqueoInicio ?? c.inicio));
      hasta = math.max(hasta, _minLocal(c.bloqueoFin ?? c.fin));
    }
    desde = (desde ~/ 60) * 60;
    hasta = ((hasta + 59) ~/ 60) * 60;
    final alto = (hasta - desde) * _pxMin;

    final ahora = FechaUtils.ahoraGuatemala();
    final esHoy = ahora.year == fecha.year && ahora.month == fecha.month && ahora.day == fecha.day;
    final esPasado = DateTime(fecha.year, fecha.month, fecha.day).isBefore(DateTime(ahora.year, ahora.month, ahora.day));
    final minAhora = ahora.hour * 60 + ahora.minute;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Leyenda(),
        Expanded(
          child: LayoutBuilder(builder: (context, c) {
            final n = cal.fisioterapeutas.length;
            final anchoCol = math.max(220.0, (c.maxWidth - _gutter - 32) / math.max(1, n));
            final anchoTotal = _gutter + anchoCol * n + 32;

            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: math.max(anchoTotal, c.maxWidth),
                child: Column(
                  children: [
                    // Encabezados de columna
                    Container(
                      padding: const EdgeInsets.only(left: 16 + _gutter, right: 16),
                      decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Marca.borde))),
                      child: Row(
                        children: [
                          for (final f in cal.fisioterapeutas)
                            SizedBox(
                              width: anchoCol,
                              child: _EncabezadoFisio(
                                nombre: f.nombre,
                                color: _hex(f.color),
                                citas: cal.citas
                                    .where((x) => x.fisioterapeutaId == f.id && !const ['CANCELADA', 'REPROGRAMADA', 'EXPIRADA'].contains(x.estado))
                                    .length,
                                turno: dia?.fisioterapeutas.where((d) => d.id == f.id).firstOrNull?.bloques
                                        .map((b) => '${b.inicio.substring(0, 5)}–${b.fin.substring(0, 5)}')
                                        .join(' · ') ??
                                    '',
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                        child: SizedBox(
                          height: alto + 8,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              // Líneas y etiquetas de hora
                              for (var m = desde; m <= hasta; m += 60)
                                Positioned(
                                  top: (m - desde) * _pxMin,
                                  left: 0,
                                  right: 0,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: _gutter,
                                        child: Transform.translate(
                                          offset: const Offset(0, -7),
                                          child: Text('${(m ~/ 60).toString().padLeft(2, '0')}:00',
                                              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Marca.grisClaro)),
                                        ),
                                      ),
                                      Expanded(child: Container(height: 1, color: Marca.bordeSuave)),
                                    ],
                                  ),
                                ),
                              // Columnas
                              for (final (i, f) in cal.fisioterapeutas.indexed)
                                Positioned(
                                  top: 0,
                                  left: _gutter + i * anchoCol,
                                  width: anchoCol,
                                  height: alto,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4),
                                    child: _ColumnaFisio(
                                      fisioId: f.id,
                                      fecha: fecha,
                                      info: dia?.fisioterapeutas.where((d) => d.id == f.id).firstOrNull,
                                      citas: cal.citas.where((x) => x.fisioterapeutaId == f.id && x.estado != 'REPROGRAMADA').toList(),
                                      desde: desde,
                                      hasta: hasta,
                                      minAhora: esHoy ? minAhora : (esPasado ? 24 * 60 : -1),
                                      puedeAgendar: puedeAgendar,
                                    ),
                                  ),
                                ),
                              // Línea de "ahora"
                              if (esHoy && minAhora >= desde && minAhora <= hasta)
                                Positioned(
                                  top: (minAhora - desde) * _pxMin - 1,
                                  left: _gutter - 6,
                                  right: 0,
                                  child: Row(
                                    children: [
                                      Container(width: 10, height: 10, decoration: const BoxDecoration(color: Marca.magenta, shape: BoxShape.circle)),
                                      Expanded(child: Container(height: 2, color: Marca.magenta)),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _ColumnaFisio extends StatelessWidget {
  const _ColumnaFisio({
    required this.fisioId,
    required this.fecha,
    required this.info,
    required this.citas,
    required this.desde,
    required this.hasta,
    required this.minAhora,
    required this.puedeAgendar,
  });

  final int fisioId;
  final DateTime fecha;
  final CalendarioDiaFisio? info;
  final List<Cita> citas;
  final int desde;
  final int hasta;
  final int minAhora; // -1 = día futuro; 1440 = día pasado
  final bool puedeAgendar;

  double _y(int m) => (m - desde) * AgendaGrillaDia._pxMin;

  @override
  Widget build(BuildContext context) {
    final bloques = info?.bloques ?? const <CalendarioBloque>[];
    final ocupadas = <(int, int)>[
      for (final c in citas)
        if (EstadoCita.fromCodigo(c.estado) != EstadoCita.cancelada && c.estado != 'EXPIRADA')
          (AgendaGrillaDia._minLocal(c.bloqueoInicio ?? c.inicio), AgendaGrillaDia._minLocal(c.bloqueoFin ?? c.fin)),
    ];
    final ausencias = <(int, int)>[
      for (final a in info?.ausencias ?? const <CalendarioAusencia>[])
        (math.max(desde, _minAusencia(a.inicio, true)), math.min(hasta, _minAusencia(a.fin, false))),
    ];

    // Huecos libres de 30 min dentro de los turnos
    final libres = <int>[];
    for (final b in bloques) {
      final bi = AgendaGrillaDia._min(b.inicio);
      final bf = AgendaGrillaDia._min(b.fin);
      for (var m = bi; m + AgendaGrillaDia._pasoLibre <= bf; m += AgendaGrillaDia._pasoLibre) {
        final fin = m + AgendaGrillaDia._pasoLibre;
        bool cruza((int, int) r) => r.$1 < fin && r.$2 > m;
        final enDescanso = b.descansos.any((d) => AgendaGrillaDia._min(d.inicio) < fin && AgendaGrillaDia._min(d.fin) > m);
        if (enDescanso || ocupadas.any(cruza) || ausencias.any(cruza) || m < minAhora) continue;
        libres.add(m);
      }
    }

    return Stack(
      children: [
        // Fondo: fuera de turno
        Positioned.fill(
          child: Container(decoration: BoxDecoration(color: const Color(0xFFF1F4F7), borderRadius: BorderRadius.circular(10))),
        ),
        // Turnos (disponibles)
        for (final b in bloques)
          Positioned(
            top: _y(AgendaGrillaDia._min(b.inicio)),
            height: (AgendaGrillaDia._min(b.fin) - AgendaGrillaDia._min(b.inicio)) * AgendaGrillaDia._pxMin,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Marca.borde),
              ),
            ),
          ),
        // Descansos
        for (final b in bloques)
          for (final d in b.descansos)
            Positioned(
              top: _y(AgendaGrillaDia._min(d.inicio)),
              height: (AgendaGrillaDia._min(d.fin) - AgendaGrillaDia._min(d.inicio)) * AgendaGrillaDia._pxMin,
              left: 1,
              right: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CustomPaint(
                  painter: _Rayas(color: Marca.lima.withValues(alpha: 0.35), fondo: Marca.limaTenue),
                  child: Center(
                    child: Text(d.descripcion ?? 'Descanso',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Marca.limaProfundo, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
            ),
        // Ausencias
        for (final (ai, af) in ausencias)
          if (af > ai)
            Positioned(
              top: _y(ai),
              height: (af - ai) * AgendaGrillaDia._pxMin,
              left: 1,
              right: 1,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: const Color(0xFFFDECEE), borderRadius: BorderRadius.circular(6)),
                child: const Text('Ausente', style: TextStyle(color: Marca.error, fontWeight: FontWeight.w700, fontSize: 12)),
              ),
            ),
        // Huecos libres
        if (puedeAgendar)
          for (final m in libres)
            Positioned(
              top: _y(m) + 1,
              height: AgendaGrillaDia._pasoLibre * AgendaGrillaDia._pxMin - 2,
              left: 2,
              right: 2,
              child: _HuecoLibre(
                hora: '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}',
                onTap: () {
                  final local = DateTime(fecha.year, fecha.month, fecha.day, m ~/ 60, m % 60);
                  context.go('/citas/nueva', extra: {
                    'fisioId': fisioId,
                    'fecha': FechaUtils.formatYmd(local),
                    'inicio': FechaUtils.toUtcIso(local),
                  });
                },
              ),
            ),
        // Citas
        for (final c in citas) ..._bloqueCita(context, c),
      ],
    );
  }

  int _minAusencia(String iso, bool inicio) {
    final gt = FechaUtils.aGuatemala(FechaUtils.parseUtc(iso)!);
    final mismoDia = gt.year == fecha.year && gt.month == fecha.month && gt.day == fecha.day;
    if (!mismoDia) return inicio ? desde : hasta;
    return gt.hour * 60 + gt.minute;
  }

  List<Widget> _bloqueCita(BuildContext context, Cita c) {
    final estado = EstadoCita.fromCodigo(c.estado);
    final ini = AgendaGrillaDia._minLocal(c.inicio);
    final fin = AgendaGrillaDia._minLocal(c.fin);
    final bIni = AgendaGrillaDia._minLocal(c.bloqueoInicio ?? c.inicio);
    final bFin = AgendaGrillaDia._minLocal(c.bloqueoFin ?? c.fin);
    final cancelada = estado == EstadoCita.cancelada;
    final alto = math.max(28.0, (fin - ini) * AgendaGrillaDia._pxMin - 2);
    final tt = Theme.of(context).textTheme;

    return [
      // Tiempo de traslado (domicilio / hospital)
      if (bIni < ini)
        Positioned(
          top: _y(bIni),
          height: (ini - bIni) * AgendaGrillaDia._pxMin,
          left: 6,
          right: 6,
          child: CustomPaint(painter: _Rayas(color: estado.color.withValues(alpha: 0.18), fondo: Colors.transparent)),
        ),
      if (bFin > fin)
        Positioned(
          top: _y(fin),
          height: (bFin - fin) * AgendaGrillaDia._pxMin,
          left: 6,
          right: 6,
          child: CustomPaint(painter: _Rayas(color: estado.color.withValues(alpha: 0.18), fondo: Colors.transparent)),
        ),
      Positioned(
        top: _y(ini) + 1,
        height: alto,
        left: 3,
        right: 3,
        child: Opacity(
          opacity: cancelada ? 0.55 : 1,
          child: Material(
            color: Color.alphaBlend(estado.color.withValues(alpha: 0.1), Colors.white),
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.antiAlias,
            child: Tooltip(
              message: '${c.paciente}\n${c.servicio} · ${Etiquetas.modalidad(c.modalidad)}\n${c.fisioterapeuta}',
              waitDuration: const Duration(milliseconds: 400),
              child: InkWell(
              onTap: () => context.go('/citas/${c.id}'),
              child: Container(
                decoration: BoxDecoration(border: Border(left: BorderSide(color: estado.color, width: 3))),
                padding: const EdgeInsets.fromLTRB(8, 5, 6, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(estado.icono, size: 12, color: estado.color),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${FechaUtils.formatHora(FechaUtils.parseUtc(c.inicio)!)}–${FechaUtils.formatHora(FechaUtils.parseUtc(c.fin)!)}',
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: tt.labelSmall?.copyWith(color: estado.color, fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (c.fisioElegido) const Icon(Icons.star_rounded, size: 12, color: Marca.magenta),
                        if (c.modalidad != 'CLINICA') const Icon(Icons.home_outlined, size: 12, color: Marca.gris),
                      ],
                    ),
                    // QA RD-03: en citas cortas (45 min) el servicio va en la misma línea del paciente
                    if (alto > 40 && alto <= 60)
                      Text('${c.paciente} · ${c.servicio}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.labelLarge?.copyWith(
                              fontSize: 12, decoration: cancelada ? TextDecoration.lineThrough : null)),
                    if (alto > 60)
                      Text(c.paciente,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.labelLarge?.copyWith(
                              fontSize: 13, decoration: cancelada ? TextDecoration.lineThrough : null)),
                    if (alto > 60)
                      Text(c.servicio, maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.bodySmall?.copyWith(fontSize: 11)),
                  ],
                ),
              ),
            ),
            ),
          ),
        ),
      ),
    ];
  }
}

class _HuecoLibre extends StatefulWidget {
  const _HuecoLibre({required this.hora, required this.onTap});

  final String hora;
  final VoidCallback onTap;

  @override
  State<_HuecoLibre> createState() => _HuecoLibreState();
}

class _HuecoLibreState extends State<_HuecoLibre> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          decoration: BoxDecoration(
            color: _hover ? Marca.azulTenue : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: _hover ? Marca.azulCielo : Colors.transparent, style: BorderStyle.solid),
          ),
          alignment: Alignment.center,
          child: _hover
              ? Text('+ Agendar ${widget.hora}', style: const TextStyle(color: Marca.azul, fontSize: 12, fontWeight: FontWeight.w700))
              : null,
        ),
      ),
    );
  }
}

class _EncabezadoFisio extends StatelessWidget {
  const _EncabezadoFisio({required this.nombre, required this.color, required this.citas, required this.turno});

  final String nombre;
  final Color color;
  final int citas;
  final String turno;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      child: Row(
        children: [
          Container(width: 4, height: 32, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nombre, maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.titleSmall),
                Text(turno.isEmpty ? 'No trabaja este día' : 'Turno $turno',
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.bodySmall),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: Marca.fondo, borderRadius: BorderRadius.circular(20), border: Border.all(color: Marca.borde)),
            child: Text('$citas', style: tt.labelMedium),
          ),
        ],
      ),
    );
  }
}

class _Leyenda extends StatelessWidget {
  const _Leyenda();

  @override
  Widget build(BuildContext context) {
    Widget item(Widget muestra, String texto) => Padding(
          padding: const EdgeInsets.only(right: 18),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(width: 14, height: 14, child: muestra),
            const SizedBox(width: 6),
            Text(texto, style: Theme.of(context).textTheme.bodySmall),
          ]),
        );
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Wrap(
        runSpacing: 6,
        children: [
          item(Container(decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Marca.borde), borderRadius: BorderRadius.circular(3))), 'Disponible (clic para agendar)'),
          item(Container(decoration: BoxDecoration(color: const Color(0xFFF1F4F7), borderRadius: BorderRadius.circular(3))), 'Fuera de turno'),
          item(ClipRRect(borderRadius: BorderRadius.circular(3), child: CustomPaint(painter: _Rayas(color: Marca.lima.withValues(alpha: 0.5), fondo: Marca.limaTenue))), 'Descanso'),
          item(Container(decoration: BoxDecoration(color: const Color(0xFFFDECEE), borderRadius: BorderRadius.circular(3))), 'Ausencia'),
          item(const Icon(Icons.star_rounded, size: 14, color: Marca.magenta), 'Fisio elegido'),
          item(const Icon(Icons.home_outlined, size: 14, color: Marca.gris), 'Domicilio / hospital'),
        ],
      ),
    );
  }
}

/// Patrón de rayas diagonales.
class _Rayas extends CustomPainter {
  _Rayas({required this.color, required this.fondo});

  final Color color;
  final Color fondo;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = fondo);
    final p = Paint()
      ..color = color
      ..strokeWidth = 2;
    for (double x = -size.height; x < size.width; x += 8) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), p);
    }
  }

  @override
  bool shouldRepaint(covariant _Rayas old) => old.color != color || old.fondo != fondo;
}

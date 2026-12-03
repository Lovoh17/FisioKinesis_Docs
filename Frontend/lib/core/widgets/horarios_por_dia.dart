import 'package:material_ui/material_ui.dart';

import '../../features/citas/domain/cita.dart';
import '../theme/app_theme.dart';
import '../utils/fecha_utils.dart';

/// Horarios libres agrupados por día (hora local de Guatemala), separados en mañana y tarde.
class HorariosPorDia extends StatefulWidget {
  const HorariosPorDia({super.key, required this.slots, required this.seleccionado, required this.onSeleccionar, this.diasIniciales = 3});

  final List<HorarioLibreSlot> slots;
  final HorarioLibreSlot? seleccionado;
  final ValueChanged<HorarioLibreSlot> onSeleccionar;
  final int diasIniciales;

  @override
  State<HorariosPorDia> createState() => _HorariosPorDiaState();
}

class _HorariosPorDiaState extends State<HorariosPorDia> {
  late int _diasVisibles = widget.diasIniciales;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final porDia = <String, List<(DateTime, HorarioLibreSlot)>>{};
    for (final s in widget.slots) {
      final gt = FechaUtils.aGuatemala(FechaUtils.parseUtc(s.inicio)!);
      porDia.putIfAbsent(FechaUtils.formatYmd(gt), () => []).add((gt, s));
    }
    final dias = porDia.keys.toList()..sort();
    // El día del horario seleccionado siempre se muestra
    final sel = widget.seleccionado == null ? null : FechaUtils.formatYmd(FechaUtils.aGuatemala(FechaUtils.parseUtc(widget.seleccionado!.inicio)!));
    final idxSel = sel == null ? -1 : dias.indexOf(sel);
    final visibles = dias.take(idxSel >= _diasVisibles ? idxSel + 1 : _diasVisibles).toList();

    Widget grupo(String titulo, List<(DateTime, HorarioLibreSlot)> items) {
      if (items.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 64,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(titulo, style: tt.labelSmall?.copyWith(color: Marca.grisClaro, letterSpacing: 0.6)),
              ),
            ),
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final (gt, s) in items)
                    _ChipHora(
                      texto: '${gt.hour.toString().padLeft(2, '0')}:${gt.minute.toString().padLeft(2, '0')}',
                      seleccionado: widget.seleccionado == s ||
                          (widget.seleccionado != null &&
                              widget.seleccionado!.inicio == s.inicio &&
                              widget.seleccionado!.fisioterapeutaId == s.fisioterapeutaId),
                      onTap: () => widget.onSeleccionar(s),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final d in visibles)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Marca.borde)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 15, color: Marca.azul),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_capitalizar(FechaUtils.formatFechaLarga(DateTime.parse(d))), style: tt.titleSmall)),
                    Text('${porDia[d]!.length} horarios', style: tt.bodySmall),
                  ],
                ),
                const SizedBox(height: 12),
                grupo('MAÑANA', porDia[d]!.where((e) => e.$1.hour < 12).toList()),
                grupo('TARDE', porDia[d]!.where((e) => e.$1.hour >= 12).toList()),
              ],
            ),
          ),
        if (visibles.length < dias.length)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => setState(() => _diasVisibles += 3),
              icon: const Icon(Icons.expand_more_rounded),
              label: Text('Ver más días (${dias.length - visibles.length})'),
            ),
          ),
      ],
    );
  }

  static String _capitalizar(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _ChipHora extends StatelessWidget {
  const _ChipHora({required this.texto, required this.seleccionado, required this.onTap});

  final String texto;
  final bool seleccionado;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: seleccionado ? Marca.azul : Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          width: 64,
          padding: const EdgeInsets.symmetric(vertical: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: seleccionado ? Marca.azul : Marca.borde),
          ),
          child: Text(
            texto,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: seleccionado ? Colors.white : Marca.tinta,
            ),
          ),
        ),
      ),
    );
  }
}

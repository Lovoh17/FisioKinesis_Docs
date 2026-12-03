import 'package:material_ui/material_ui.dart';

import '../theme/estado_cita_style.dart';

/// Distintivo accesible de estado: combina color e ícono (según Pantallas.md).
class EstadoCitaBadge extends StatelessWidget {
  const EstadoCitaBadge({
    super.key,
    required this.estadoCodigo,
    this.compact = false,
  });

  final String estadoCodigo;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final estado = EstadoCita.fromCodigo(estadoCodigo);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 10,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: estado.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: estado.color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(estado.icono, size: compact ? 13 : 15, color: estado.color),
          const SizedBox(width: 4),
          Text(
            estado.etiqueta,
            style: TextStyle(
              color: estado.color,
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

/// Estados posibles de una cita según la máquina de estados (RN-10).
enum EstadoCita {
  pendientePago('PENDIENTE_PAGO', 'Pendiente de pago', Icons.hourglass_top_rounded, Color(0xFFB86E00)),
  programada('PROGRAMADA', 'Programada', Icons.event_available_rounded, Color(0xFF1478B4)),
  confirmada('CONFIRMADA', 'Confirmada', Icons.verified_rounded, Color(0xFF0E8A7E)),
  enCurso('EN_CURSO', 'En curso', Icons.play_circle_filled_rounded, Color(0xFF5B45B0)),
  completada('COMPLETADA', 'Completada', Icons.check_circle_rounded, Color(0xFF2E8540)),
  cancelada('CANCELADA', 'Cancelada', Icons.cancel_rounded, Color(0xFFC62E3A)),
  reprogramada('REPROGRAMADA', 'Reprogramada', Icons.update_rounded, Color(0xFF7A6A99)),
  noAsistio('NO_ASISTIO', 'No asistió', Icons.person_off_rounded, Color(0xFFD8066B)),
  expirada('EXPIRADA', 'Expirada', Icons.timer_off_rounded, Color(0xFF8A949E));

  const EstadoCita(this.codigo, this.etiqueta, this.icono, this.color);

  final String codigo;
  final String etiqueta;
  final IconData icono;
  final Color color;

  static EstadoCita fromCodigo(String codigo) {
    return EstadoCita.values.firstWhere(
      (e) => e.codigo == codigo,
      orElse: () => EstadoCita.programada,
    );
  }

  bool get esFinal =>
      this == completada ||
      this == cancelada ||
      this == reprogramada ||
      this == noAsistio ||
      this == expirada;

  bool get puedeConfirmar => this == programada;
  bool get puedeCheckIn => this == programada || this == confirmada;
  bool get puedeIniciar => this == programada || this == confirmada;
  bool get puedeFinalizar => this == enCurso;
  bool get puedeCancelar =>
      this == pendientePago || this == programada || this == confirmada;
  bool get puedeReprogramar => this == programada || this == confirmada;
  bool get puedeNoShow => this == programada || this == confirmada;
}

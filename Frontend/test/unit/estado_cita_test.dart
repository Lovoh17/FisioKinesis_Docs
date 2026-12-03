import 'package:fisioagenda/core/theme/estado_cita_style.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EstadoCita (RN-10)', () {
    test('transiciones permitidas para PROGRAMADA y CONFIRMADA', () {
      expect(EstadoCita.programada.puedeConfirmar, isTrue);
      expect(EstadoCita.programada.puedeCheckIn, isTrue);
      expect(EstadoCita.programada.puedeReprogramar, isTrue);
      expect(EstadoCita.programada.puedeCancelar, isTrue);
      expect(EstadoCita.programada.puedeFinalizar, isFalse);

      expect(EstadoCita.confirmada.puedeConfirmar, isFalse);
      expect(EstadoCita.confirmada.puedeCheckIn, isTrue);
      expect(EstadoCita.confirmada.puedeIniciar, isTrue);
    });

    test('EN_CURSO solo permite finalizar y estados finales bloquean acciones', () {
      expect(EstadoCita.enCurso.puedeFinalizar, isTrue);
      expect(EstadoCita.enCurso.puedeCancelar, isFalse);

      for (final estado in [
        EstadoCita.completada,
        EstadoCita.cancelada,
        EstadoCita.reprogramada,
        EstadoCita.noAsistio,
        EstadoCita.expirada,
      ]) {
        expect(estado.esFinal, isTrue);
        expect(estado.puedeConfirmar, isFalse);
        expect(estado.puedeReprogramar, isFalse);
        expect(estado.puedeFinalizar, isFalse);
      }
    });
  });
}

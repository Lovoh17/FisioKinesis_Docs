import 'package:fisioagenda/core/utils/fecha_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(FechaUtils.init);

  group('FechaUtils (UTC <-> America/Guatemala)', () {
    test('convierte UTC a hora de Guatemala (UTC-6)', () {
      final utc = DateTime.utc(2026, 12, 14, 15, 30);
      final gt = FechaUtils.aGuatemala(utc);

      expect(gt.year, 2026);
      expect(gt.month, 12);
      expect(gt.day, 14);
      expect(gt.hour, 9);
      expect(gt.minute, 30);
      expect(FechaUtils.formatHora(utc), '09:30');
    });

    test('convierte hora local Guatemala a UTC correctamente', () {
      final localGt = DateTime(2026, 12, 14, 8, 0);
      final utc = FechaUtils.guatemalaAUct(localGt);

      expect(utc.isUtc, isTrue);
      expect(utc.hour, 14);
      expect(utc.minute, 0);
    });

    test('parseUtc maneja cadenas nulas o vacías', () {
      expect(FechaUtils.parseUtc(null), isNull);
      expect(FechaUtils.parseUtc(''), isNull);
      expect(FechaUtils.parseUtc('2026-12-01T16:00:00Z')?.hour, 16);
    });
  });
}

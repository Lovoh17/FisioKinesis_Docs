import 'package:fisioagenda/core/router/role_guard.dart';
import 'package:fisioagenda/features/auth/domain/usuario.dart';
import 'package:fisioagenda/features/notificaciones/data/notificaciones_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const recepcion = Usuario(id: 2, email: 'recepcion@fisioagenda.test', nombre: 'Recepción', roles: ['RECEPCION']);
  const admin = Usuario(id: 1, email: 'admin@fisioagenda.test', nombre: 'Admin', roles: ['ADMIN']);
  const fisio = Usuario(id: 3, email: 'carlos@fisioagenda.test', nombre: 'Carlos', roles: ['FISIOTERAPEUTA'], fisioterapeutaId: 2);

  group('Rutas nuevas', () {
    test('recuperar y restablecer contraseña son públicas', () {
      expect(redirectPorRol(inicializado: true, usuario: null, location: '/olvide'), isNull);
      expect(redirectPorRol(inicializado: true, usuario: null, location: '/restablecer'), isNull);
    });

    test('reportes: recepción y admin sí, fisio no', () {
      expect(redirectPorRol(inicializado: true, usuario: recepcion, location: '/reportes'), isNull);
      expect(redirectPorRol(inicializado: true, usuario: admin, location: '/reportes'), isNull);
      expect(redirectPorRol(inicializado: true, usuario: fisio, location: '/reportes'), isNotNull);
    });

    test('auditoría solo admin', () {
      expect(redirectPorRol(inicializado: true, usuario: admin, location: '/auditoria'), isNull);
      expect(redirectPorRol(inicializado: true, usuario: recepcion, location: '/auditoria'), isNotNull);
    });
  });

  group('Aviso.fromJson', () {
    test('lee el formato de la API y del evento en tiempo real', () {
      final a = Aviso.fromJson({
        'id': 'abc',
        'tipo': 'CITA_ASIGNADA',
        'titulo': 'Nueva cita asignada',
        'mensaje': 'María · Sesión · martes',
        'citaId': 12,
        'fecha': '2026-12-15T15:00:00Z',
        'leida': false,
      });
      expect(a.id, 'abc');
      expect(a.citaId, 12);
      expect(a.leida, isFalse);
      expect(a.copyWith(leida: true).leida, isTrue);
    });

    test('tolera campos faltantes del evento de Reverb', () {
      final a = Aviso.fromJson({'tipo': 'RECORDATORIO', 'titulo': 'Recordatorio de cita', 'mensaje': 'Mañana 09:00'});
      expect(a.id, isNotEmpty);
      expect(a.citaId, isNull);
    });
  });
}

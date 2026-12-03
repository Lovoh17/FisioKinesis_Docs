import 'package:fisioagenda/core/router/role_guard.dart';
import 'package:fisioagenda/features/auth/domain/usuario.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const admin = Usuario(
    id: 1,
    email: 'admin@fisioagenda.test',
    nombre: 'Admin Demo',
    roles: ['ADMIN'],
  );
  const fisio = Usuario(
    id: 2,
    email: 'carlos@fisioagenda.test',
    nombre: 'Carlos Demo',
    roles: ['FISIOTERAPEUTA'],
    fisioterapeutaId: 2,
  );
  const paciente = Usuario(
    id: 3,
    email: 'paciente@fisioagenda.test',
    nombre: 'María Ruiz',
    roles: ['PACIENTE'],
    pacienteId: 1,
  );

  group('redirectPorRol', () {
    test('usuario no autenticado va a /login excepto rutas públicas', () {
      expect(
        redirectPorRol(inicializado: true, usuario: null, location: '/agenda'),
        '/login',
      );
      expect(
        redirectPorRol(inicializado: true, usuario: null, location: '/registro'),
        isNull,
      );
    });

    test('paciente solo puede navegar en /portal/*', () {
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: paciente,
          location: '/agenda',
        ),
        '/portal/citas',
      );
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: paciente,
          location: '/portal/reservar',
        ),
        isNull,
      );
    });

    test('fisioterapeuta no accede a /usuarios ni /pagos ni /portal', () {
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: fisio,
          location: '/usuarios',
        ),
        '/dashboard',
      );
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: fisio,
          location: '/pagos',
        ),
        '/dashboard',
      );
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: fisio,
          location: '/portal/citas',
        ),
        '/dashboard',
      );
    });

    test('admin accede a /usuarios y /catalogos', () {
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: admin,
          location: '/usuarios',
        ),
        isNull,
      );
      expect(
        redirectPorRol(
          inicializado: true,
          usuario: admin,
          location: '/catalogos',
        ),
        isNull,
      );
    });
  });
}

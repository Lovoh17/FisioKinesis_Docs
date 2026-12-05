import 'package:fisioagenda/core/router/role_guard.dart';
import 'package:fisioagenda/core/utils/etiquetas.dart';
import 'package:fisioagenda/features/auth/domain/usuario.dart';
import 'package:fisioagenda/features/pagos/domain/orden.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const recepcion = Usuario(id: 2, email: 'recepcion@fisioagenda.test', nombre: 'Recepción', roles: ['RECEPCION']);
  const fisio = Usuario(id: 3, email: 'carlos@fisioagenda.test', nombre: 'Carlos', roles: ['FISIOTERAPEUTA'], fisioterapeutaId: 2);

  test('etiquetas legibles para modalidades, roles y fechas (QA F-06, F-07, AD-07)', () {
    expect(Etiquetas.modalidad('CLINICA'), 'En clínica');
    expect(Etiquetas.modalidad('DOMICILIO'), 'A domicilio');
    expect(Etiquetas.roles(['ADMIN', 'FISIOTERAPEUTA']), 'Administración · Fisioterapeuta');
    expect(Etiquetas.rol('RECEPCION'), 'Recepción');
    expect(Etiquetas.fechaYmd('2026-12-24'), '24/12/2026');
    expect(Etiquetas.modalidad('NUEVA_MODALIDAD'), 'Nueva modalidad');
  });

  test('Caja vive en /caja: recepción entra, fisio no (QA D-07)', () {
    expect(redirectPorRol(inicializado: true, usuario: recepcion, location: '/caja'), isNull);
    expect(redirectPorRol(inicializado: true, usuario: fisio, location: '/caja'), isNotNull);
  });

  test('recepción no entra a usuarios ni auditoría escribiendo la dirección (QA RC-01)', () {
    expect(redirectPorRol(inicializado: true, usuario: recepcion, location: '/usuarios'), isNotNull);
    expect(redirectPorRol(inicializado: true, usuario: recepcion, location: '/auditoria'), isNotNull);
    expect(redirectPorRol(inicializado: true, usuario: recepcion, location: '/catalogos'), isNotNull);
  });

  test('la orden trae paciente y fecha de la cita (QA F-01)', () {
    final o = Orden.fromJson({
      'id': 5, 'numero': 'ORD-2026-000005', 'estado': 'ABIERTA', 'total': 285, 'pagado': 0, 'saldo': 285,
      'pacienteId': 1, 'pacienteNombre': 'María Ruiz Demo', 'pacienteCodigo': 'FK-000001',
      'citaInicio': '2026-12-15T16:00:00Z', 'codigoReserva': 'ABC12345',
    });
    expect(o.pacienteNombre, 'María Ruiz Demo');
    expect(o.pacienteCodigo, 'FK-000001');
    expect(o.citaInicio, isNotNull);
  });
}

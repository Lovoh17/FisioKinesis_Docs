import '../../features/auth/domain/usuario.dart';

/// Evalúa si [usuario] tiene acceso a la ruta [location] y devuelve redirect o null.
String? redirectPorRol({
  required bool inicializado,
  required Usuario? usuario,
  required String location,
}) {
  if (!inicializado) return null;

  const rutasPublicas = {'/login', '/registro', '/olvide', '/restablecer'};
  final esPublica = rutasPublicas.contains(location);

  if (usuario == null) {
    return esPublica ? null : '/login';
  }

  if (esPublica || location == '/') {
    return usuario.rutaInicial;
  }

  final esPortal = location.startsWith('/portal');

  // Paciente solo entra al portal
  if (usuario.esPaciente && !usuario.esClinica) {
    return esPortal ? null : '/portal/citas';
  }

  // Personal de clínica no entra a /portal/*
  if (usuario.esClinica && esPortal) {
    return usuario.rutaInicial;
  }

  // Rutas exclusivas de ADMIN
  if ((location.startsWith('/usuarios') || location.startsWith('/catalogos') || location.startsWith('/auditoria')) &&
      !usuario.esAdmin) {
    return usuario.rutaInicial;
  }

  // Caja y nueva cita solo ADMIN / RECEPCION
  if ((location.startsWith('/pagos') || location.startsWith('/caja') || location.startsWith('/citas/nueva') || location.startsWith('/reportes')) &&
      !usuario.esPersonalClinica) {
    return usuario.rutaInicial;
  }

  return null;
}

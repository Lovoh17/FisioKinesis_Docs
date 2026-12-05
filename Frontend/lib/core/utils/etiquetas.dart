/// Nombres legibles para los códigos que manda la API (QA F-06, F-07, AF-06).
/// Un solo lugar para que "CLINICA" se lea igual en Agenda, Mi agenda, Catálogos y Caja.
abstract final class Etiquetas {
  static const _modalidades = {
    'CLINICA': 'En clínica',
    'DOMICILIO': 'A domicilio',
    'HOSPITAL': 'En hospital',
  };

  static const _roles = {
    'ADMIN': 'Administración',
    'RECEPCION': 'Recepción',
    'FISIOTERAPEUTA': 'Fisioterapeuta',
    'PACIENTE': 'Paciente',
  };

  static String modalidad(String? codigo) => _modalidades[codigo] ?? _capitalizar(codigo);

  static String rol(String? codigo) => _roles[codigo] ?? _capitalizar(codigo);

  static String roles(Iterable<String> codigos) => codigos.map(rol).join(' · ');

  /// "2026-12-24" → "24/12/2026" (QA AD-07).
  static String fechaYmd(String ymd) {
    final p = ymd.split('-');
    return p.length == 3 ? '${p[2].padLeft(2, '0')}/${p[1].padLeft(2, '0')}/${p[0]}' : ymd;
  }

  static String _capitalizar(String? s) {
    if (s == null || s.isEmpty) return '';
    final t = s.replaceAll('_', ' ').toLowerCase();
    return t[0].toUpperCase() + t.substring(1);
  }
}

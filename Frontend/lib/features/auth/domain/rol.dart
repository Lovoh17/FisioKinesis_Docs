/// Códigos de rol en el backend (Backend/routes/api.php).
enum Rol {
  admin('ADMIN', 'Administrador'),
  recepcion('RECEPCION', 'Recepción'),
  fisioterapeuta('FISIOTERAPEUTA', 'Fisioterapeuta'),
  paciente('PACIENTE', 'Paciente');

  const Rol(this.codigo, this.etiqueta);

  final String codigo;
  final String etiqueta;

  static Rol? tryFromCodigo(String codigo) {
    for (final r in Rol.values) {
      if (r.codigo == codigo) return r;
    }
    return null;
  }
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'paciente.freezed.dart';
part 'paciente.g.dart';

@freezed
abstract class ContactoPersona with _$ContactoPersona {
  const factory ContactoPersona({
    required String tipo,
    required String valor,
    @Default(false) bool esWhatsapp,
    @Default(false) bool esPrincipal,
  }) = _ContactoPersona;

  factory ContactoPersona.fromJson(Map<String, dynamic> json) =>
      _$ContactoPersonaFromJson(json);
}

@freezed
abstract class CondicionPaciente with _$CondicionPaciente {
  const factory CondicionPaciente({
    required int id,
    required String tipo,
    required String descripcion,
    String? fecha,
  }) = _CondicionPaciente;

  factory CondicionPaciente.fromJson(Map<String, dynamic> json) =>
      _$CondicionPacienteFromJson(json);
}

@freezed
abstract class ContactoEmergencia with _$ContactoEmergencia {
  const factory ContactoEmergencia({
    required String nombre,
    required String parentesco,
    required String telefono,
  }) = _ContactoEmergencia;

  factory ContactoEmergencia.fromJson(Map<String, dynamic> json) =>
      _$ContactoEmergenciaFromJson(json);
}

@freezed
abstract class DireccionPaciente with _$DireccionPaciente {
  const factory DireccionPaciente({
    required int id,
    String? alias,
    required String linea1,
    String? referencia,
    int? zona,
    int? municipioId,
    @Default(false) bool esPrincipal,
  }) = _DireccionPaciente;

  factory DireccionPaciente.fromJson(Map<String, dynamic> json) =>
      _$DireccionPacienteFromJson(json);
}

@freezed
abstract class CitaResumenPaciente with _$CitaResumenPaciente {
  const factory CitaResumenPaciente({
    required int id,
    required String inicio,
    required String estado,
    required String servicio,
    required String fisioterapeuta,
  }) = _CitaResumenPaciente;

  factory CitaResumenPaciente.fromJson(Map<String, dynamic> json) =>
      _$CitaResumenPacienteFromJson(json);
}

@freezed
abstract class Paciente with _$Paciente {
  const Paciente._();

  const factory Paciente({
    required int id,
    required int personaId,
    required String codigoExpediente,
    required String nombres,
    required String apellidos,
    String? fechaNacimiento,
    String? sexo,
    String? tipoDocumento,
    String? numeroDocumento,
    String? origen,
    @Default(true) bool activo,
    @Default(<ContactoPersona>[]) List<ContactoPersona> contactos,
    @Default(0) int noShows90d,
    @Default(false) bool alertaInasistencia,
    String? medicoReferente,
    String? diagnosticoReferencia,
    String? observaciones,
    @Default(<CondicionPaciente>[]) List<CondicionPaciente> condiciones,
    @Default(<ContactoEmergencia>[]) List<ContactoEmergencia> contactosEmergencia,
    @Default(<DireccionPaciente>[]) List<DireccionPaciente> direcciones,
    @Default(<CitaResumenPaciente>[]) List<CitaResumenPaciente> citas,
  }) = _Paciente;

  factory Paciente.fromJson(Map<String, dynamic> json) =>
      _$PacienteFromJson(json);

  String get nombreCompleto => '$nombres $apellidos';

  String? get telefonoPrincipal {
    for (final c in contactos) {
      if (c.tipo == 'MOVIL' || c.tipo == 'TELEFONO') return c.valor;
    }
    return null;
  }
}

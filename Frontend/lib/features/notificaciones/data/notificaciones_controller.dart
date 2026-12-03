import 'dart:async';

import 'package:dart_pusher_channels/dart_pusher_channels.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/env.dart';
import '../../../core/network/dio_client.dart';
import '../../auth/presentation/auth_controller.dart';

/// Un aviso de la campana (tabla `notifications` de Laravel).
class Aviso {
  const Aviso({
    required this.id,
    required this.tipo,
    required this.titulo,
    required this.mensaje,
    this.citaId,
    this.fecha,
    this.leida = false,
  });

  final String id;
  final String tipo;
  final String titulo;
  final String mensaje;
  final int? citaId;
  final String? fecha;
  final bool leida;

  factory Aviso.fromJson(Map<String, dynamic> j) => Aviso(
        id: (j['id'] ?? DateTime.now().microsecondsSinceEpoch).toString(),
        tipo: (j['tipo'] ?? '') as String,
        titulo: (j['titulo'] ?? 'Aviso') as String,
        mensaje: (j['mensaje'] ?? '') as String,
        citaId: (j['citaId'] as num?)?.toInt(),
        fecha: j['fecha'] as String?,
        leida: (j['leida'] ?? false) as bool,
      );

  Aviso copyWith({bool? leida}) =>
      Aviso(id: id, tipo: tipo, titulo: titulo, mensaje: mensaje, citaId: citaId, fecha: fecha, leida: leida ?? this.leida);
}

class AvisosState {
  const AvisosState({this.avisos = const [], this.noLeidas = 0, this.conectado = false, this.ultimoNuevo});

  final List<Aviso> avisos;
  final int noLeidas;
  final bool conectado; // WebSocket con Reverb activo
  final Aviso? ultimoNuevo; // para mostrar un aviso flotante

  AvisosState copyWith({List<Aviso>? avisos, int? noLeidas, bool? conectado, Aviso? ultimoNuevo, bool limpiarNuevo = false}) =>
      AvisosState(
        avisos: avisos ?? this.avisos,
        noLeidas: noLeidas ?? this.noLeidas,
        conectado: conectado ?? this.conectado,
        ultimoNuevo: limpiarNuevo ? null : (ultimoNuevo ?? this.ultimoNuevo),
      );
}

/// Campana de notificaciones: carga inicial por REST y avisos nuevos en tiempo real por
/// Laravel Reverb (protocolo Pusher). Si el WebSocket no está disponible, consulta cada 60 s.
class AvisosController extends Notifier<AvisosState> {
  PusherChannelsClient? _cliente;
  StreamSubscription? _subConexion;
  StreamSubscription? _subEvento;
  Timer? _respaldo;

  @override
  AvisosState build() {
    final usuario = ref.watch(authControllerProvider.select((s) => s.usuario?.id));
    ref.onDispose(_desconectar);
    if (usuario != null) {
      Future.microtask(_iniciar);
    }
    return const AvisosState();
  }

  Dio get _dio => ref.read(dioProvider);

  Future<void> _iniciar() async {
    final datos = await recargar();
    if (datos == null) return;
    final tr = datos['tiempoReal'] as Map<String, dynamic>?;
    final canal = datos['canal'] as String?;
    if (tr == null || canal == null || (tr['key'] ?? '').toString().isEmpty) {
      _activarRespaldo();
      return;
    }
    await _conectar(key: tr['key'] as String, puerto: (tr['puerto'] as num).toInt(), evento: tr['evento'] as String, canal: canal);
  }

  /// Vuelve a pedir la lista al servidor.
  Future<Map<String, dynamic>?> recargar() async {
    try {
      final res = await _dio.get<Map<String, dynamic>>('/notificaciones', queryParameters: {'limite': 30});
      final d = res.data!;
      state = state.copyWith(
        avisos: [for (final a in (d['data'] as List)) Aviso.fromJson(a as Map<String, dynamic>)],
        noLeidas: (d['noLeidas'] as num).toInt(),
      );
      return d;
    } catch (e) {
      debugPrint('Avisos: no se pudo cargar ($e)');
      return null;
    }
  }

  Future<void> _conectar({required String key, required int puerto, required String evento, required String canal}) async {
    final api = Uri.parse(Env.apiBaseUrl);
    final token = await ref.read(tokenStorageProvider).getAccessToken();
    if (token == null) return;

    final opciones = PusherChannelsOptions.fromHost(
      scheme: api.scheme == 'https' ? 'wss' : 'ws',
      host: api.host,
      key: key,
      port: puerto,
      shouldSupplyMetadataQueries: true,
      metadata: PusherChannelsOptionsMetadata.byDefault(),
    );
    final cliente = PusherChannelsClient.websocket(
      options: opciones,
      connectionErrorHandler: (error, trace, refresh) {
        debugPrint('Avisos: WebSocket desconectado ($error). Reintentando…');
        state = state.copyWith(conectado: false);
        _activarRespaldo();
        refresh();
      },
    );
    final privado = cliente.privateChannel(
      canal,
      authorizationDelegate: EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
        authorizationEndpoint: Uri.parse('${Env.apiBaseUrl}/broadcasting/auth'),
        headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
      ),
    );

    _subConexion = cliente.onConnectionEstablished.listen((_) {
      privado.subscribeIfNotUnsubscribed();
      state = state.copyWith(conectado: true);
      _respaldo?.cancel();
    });
    _subEvento = privado.bind(evento).listen((e) {
      final data = e.tryGetDataAsMap();
      if (data == null) return;
      final nuevo = Aviso.fromJson(data);
      state = state.copyWith(
        avisos: [nuevo, ...state.avisos.where((a) => a.id != nuevo.id)].take(50).toList(),
        noLeidas: state.noLeidas + 1,
        ultimoNuevo: nuevo,
      );
    });
    _cliente = cliente;
    unawaited(cliente.connect());
  }

  void _activarRespaldo() {
    _respaldo ??= Timer.periodic(const Duration(seconds: 60), (_) => recargar());
  }

  void limpiarNuevo() => state = state.copyWith(limpiarNuevo: true);

  Future<void> marcarLeida(String id) async {
    state = state.copyWith(
      avisos: [for (final a in state.avisos) a.id == id ? a.copyWith(leida: true) : a],
      noLeidas: (state.noLeidas - (state.avisos.any((a) => a.id == id && !a.leida) ? 1 : 0)).clamp(0, 9999),
    );
    try {
      await _dio.post<void>('/notificaciones/$id/leer');
    } catch (_) {}
  }

  Future<void> marcarTodas() async {
    state = state.copyWith(avisos: [for (final a in state.avisos) a.copyWith(leida: true)], noLeidas: 0);
    try {
      await _dio.post<void>('/notificaciones/leer-todas');
    } catch (_) {}
  }

  void _desconectar() {
    _respaldo?.cancel();
    _respaldo = null;
    _subEvento?.cancel();
    _subConexion?.cancel();
    _cliente?.dispose();
    _cliente = null;
  }
}

final avisosProvider = NotifierProvider<AvisosController, AvisosState>(AvisosController.new);

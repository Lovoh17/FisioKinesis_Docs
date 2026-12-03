import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../network/api_exception.dart';
import '../network/dio_client.dart';

/// Pide a la API un enlace firmado temporal y lo abre en una pestaña nueva:
/// el navegador descarga el archivo (PDF / Excel) sin necesitar el token.
Future<void> abrirDescarga(BuildContext context, Dio dio, String ruta, {Map<String, dynamic>? query}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    final url = await guardApi(() async {
      final res = await dio.get<Map<String, dynamic>>(ruta, queryParameters: query);
      return res.data!['url'] as String;
    });
    final ok = await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
    if (!ok) throw const ApiException(code: 'NO_ABRE', message: 'El navegador bloqueó la descarga.');
  } on ApiException catch (e) {
    messenger?.showSnackBar(SnackBar(content: Text(e.mensajeDetallado)));
  } catch (e) {
    messenger?.showSnackBar(SnackBar(content: Text('No se pudo descargar: $e')));
  }
}

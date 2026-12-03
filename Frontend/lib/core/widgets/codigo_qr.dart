import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../theme/app_theme.dart';

/// RF-58 · Código de reserva con QR para el check-in en recepción.
class CodigoReservaQr extends StatelessWidget {
  const CodigoReservaQr({super.key, required this.codigo, this.tamano = 120});

  final String codigo;
  final double tamano;

  static Future<void> mostrar(BuildContext context, String codigo) => showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Código de reserva'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            CodigoReservaQr(codigo: codigo, tamano: 220),
            const SizedBox(height: 10),
            const Text('Muéstrelo en recepción al llegar.', textAlign: TextAlign.center),
          ]),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cerrar'))],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Marca.borde)),
        child: QrImageView(
          data: 'FISIOAGENDA:$codigo',
          size: tamano,
          padding: EdgeInsets.zero,
          eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Marca.azulProfundo),
          dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: Marca.tinta),
        ),
      ),
      const SizedBox(height: 6),
      Text(codigo, style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 15)),
    ]);
  }
}

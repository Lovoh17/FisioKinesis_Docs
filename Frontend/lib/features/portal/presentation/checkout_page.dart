import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/fecha_utils.dart';
import '../../../core/utils/formato_utils.dart';
import '../data/portal_repository.dart';

/// P20 · Checkout simulado del portal (RN-15 cuenta regresiva + RN-18 pasarela simulada).
class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({
    super.key,
    required this.ordenId,
    this.total,
    this.numeroOrden,
    this.expiraEn,
  });

  final int ordenId;
  final double? total;
  final String? numeroOrden;
  final String? expiraEn;

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _numeroCtrl = TextEditingController(text: '4242 4242 4242 4242');
  final _mesCtrl = TextEditingController(text: '12');
  final _anioCtrl = TextEditingController(text: '2028');
  final _cvvCtrl = TextEditingController(text: '123');
  final _titularCtrl = TextEditingController();

  Timer? _timer;
  Duration _restante = const Duration(minutes: 10);
  bool _procesando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _calcularRestante();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) _calcularRestante();
    });
  }

  void _calcularRestante() {
    final exp = FechaUtils.parseUtc(widget.expiraEn);
    if (exp != null) {
      final diff = exp.difference(DateTime.now().toUtc());
      setState(() => _restante = diff.isNegative ? Duration.zero : diff);
    } else if (_restante > Duration.zero) {
      setState(() => _restante -= const Duration(seconds: 1));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _numeroCtrl.dispose();
    _mesCtrl.dispose();
    _anioCtrl.dispose();
    _cvvCtrl.dispose();
    _titularCtrl.dispose();
    super.dispose();
  }

  String _formatoTiempo(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _pagar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _procesando = true;
      _error = null;
    });
    try {
      final res = await ref.read(portalRepositoryProvider).pagarOrden(
            ordenId: widget.ordenId,
            numero: FormatoUtils.soloDigitosTarjeta(_numeroCtrl.text),
            mesVence: int.parse(_mesCtrl.text.trim()),
            anioVence: int.parse(_anioCtrl.text.trim()),
            cvv: _cvvCtrl.text.trim(),
            titular: _titularCtrl.text.trim(),
          );
      ref.invalidate(portalMisCitasProvider);
      ref.invalidate(portalMisOrdenesProvider);
      if (!mounted) return;
      final pago = res['pago'] as Map<String, dynamic>?;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
          title: const Text('Pago aprobado (simulado)'),
          content: Text(
            'Autorización: ${pago?['autorizacion'] ?? "OK"}\nSu cita ha quedado programada.',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Ver mis citas'),
            ),
          ],
        ),
      );
      if (mounted) context.go('/portal/citas');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _procesando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/portal/citas'),
        ),
        title: Text('Pago ${widget.numeroOrden ?? ""}'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              avatar: const Icon(Icons.timer_outlined, size: 16),
              label: Text(_formatoTiempo(_restante)),
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.amber),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'MODO DEMOSTRACIÓN: No se realizan cobros reales.',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (widget.total != null)
                    Card(
                      child: ListTile(
                        title: const Text('Total a pagar'),
                        trailing: Text(
                          FormatoUtils.quetzales(widget.total!),
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 12),
                  if (_error != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cs.errorContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _error!,
                        style: TextStyle(color: cs.onErrorContainer),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextFormField(
                    controller: _numeroCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Número de tarjeta',
                    ),
                    validator: (v) => (v == null ||
                            FormatoUtils.soloDigitosTarjeta(v).length < 13)
                        ? 'Tarjeta inválida'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _mesCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Mes (MM)'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _anioCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Año (YYYY)'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          controller: _cvvCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'CVV'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _titularCtrl,
                    decoration: const InputDecoration(labelText: 'Titular *'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _procesando ? null : _pagar,
                    child: _procesando
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            widget.total != null
                                ? 'Pagar ${FormatoUtils.quetzales(widget.total!)}'
                                : 'Pagar ahora',
                          ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ActionChip(
                        label: const Text('Aprobada (4242)'),
                        onPressed: () =>
                            _numeroCtrl.text = '4242 4242 4242 4242',
                      ),
                      ActionChip(
                        label: const Text('Fondos insuf. (9995)'),
                        onPressed: () =>
                            _numeroCtrl.text = '4000 0000 0000 9995',
                      ),
                      ActionChip(
                        label: const Text('Rechazada (0002)'),
                        onPressed: () =>
                            _numeroCtrl.text = '4000 0000 0000 0002',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

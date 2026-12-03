import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand.dart';

/// Marco común: logo + tarjeta centrada.
class _MarcoAuth extends StatelessWidget {
  const _MarcoAuth({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Marca.fondo,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Center(child: BrandLogo(size: 44)),
              const SizedBox(height: 28),
              Card(child: Padding(padding: const EdgeInsets.all(28), child: child)),
            ]),
          ),
        ),
      ),
    );
  }
}

Widget _mensaje(String texto, {required bool ok}) => Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ok ? const Color(0xFFE9F6EC) : const Color(0xFFFDECEE),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ok ? const Color(0xFFBFE3C7) : const Color(0xFFF5C2C7)),
      ),
      child: Text(texto, style: TextStyle(color: ok ? const Color(0xFF1F6B30) : const Color(0xFF8A1C25))),
    );

/// RF-03 · Paso 1: pedir el enlace por correo.
class OlvideContrasenaPage extends ConsumerStatefulWidget {
  const OlvideContrasenaPage({super.key});

  @override
  ConsumerState<OlvideContrasenaPage> createState() => _OlvideState();
}

class _OlvideState extends ConsumerState<OlvideContrasenaPage> {
  final _email = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool _enviando = false;
  String? _ok;
  String? _error;

  Future<void> _enviar() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _enviando = true;
      _error = null;
    });
    try {
      final r = await guardApi(() async =>
          (await ref.read(dioProvider).post<Map<String, dynamic>>('/auth/forgot-password', data: {'email': _email.text.trim()})).data!);
      setState(() => _ok = r['mensaje'] as String?);
    } on ApiException catch (e) {
      setState(() => _error = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return _MarcoAuth(
      child: Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('¿Olvidó su contraseña?', style: tt.headlineSmall),
          const SizedBox(height: 6),
          Text('Escriba su correo y le enviaremos un enlace para crear una nueva.', style: tt.bodyMedium?.copyWith(color: Marca.gris)),
          const SizedBox(height: 22),
          if (_ok != null) ...[_mensaje(_ok!, ok: true), const SizedBox(height: 16)],
          if (_error != null) ...[_mensaje(_error!, ok: false), const SizedBox(height: 16)],
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo electrónico', prefixIcon: Icon(Icons.mail_outline_rounded)),
            validator: (v) => (v == null || !v.contains('@')) ? 'Escriba un correo válido' : null,
            onFieldSubmitted: (_) => _enviar(),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _enviando ? null : _enviar,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46)),
            child: _enviando
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Text('Enviar enlace'),
          ),
          const SizedBox(height: 10),
          TextButton(onPressed: () => context.go('/login'), child: const Text('Volver a iniciar sesión')),
        ]),
      ),
    );
  }
}

/// RF-03 · Paso 2: crear la contraseña nueva desde el enlace del correo (/restablecer?token=…&email=…).
class RestablecerContrasenaPage extends ConsumerStatefulWidget {
  const RestablecerContrasenaPage({super.key, required this.token, required this.email});

  final String token;
  final String email;

  @override
  ConsumerState<RestablecerContrasenaPage> createState() => _RestablecerState();
}

class _RestablecerState extends ConsumerState<RestablecerContrasenaPage> {
  final _pass = TextEditingController();
  final _pass2 = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool _enviando = false;
  bool _listo = false;
  String? _error;

  Future<void> _guardar() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _enviando = true;
      _error = null;
    });
    try {
      await guardApi(() => ref.read(dioProvider).post<void>('/auth/reset-password', data: {
            'email': widget.email,
            'token': widget.token,
            'password': _pass.text,
            'password_confirmation': _pass2.text,
          }));
      setState(() => _listo = true);
    } on ApiException catch (e) {
      setState(() => _error = e.mensajeDetallado);
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final enlaceInvalido = widget.token.isEmpty || widget.email.isEmpty;
    return _MarcoAuth(
      child: _listo
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Icon(Icons.check_circle_rounded, color: Marca.exito, size: 48),
              const SizedBox(height: 12),
              Text('Contraseña actualizada', style: tt.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text('Ya puede iniciar sesión con su nueva contraseña.', style: tt.bodyMedium?.copyWith(color: Marca.gris), textAlign: TextAlign.center),
              const SizedBox(height: 20),
              FilledButton(onPressed: () => context.go('/login'), child: const Text('Iniciar sesión')),
            ])
          : Form(
              key: _form,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Nueva contraseña', style: tt.headlineSmall),
                const SizedBox(height: 6),
                Text(enlaceInvalido ? 'El enlace está incompleto. Pida uno nuevo.' : 'Para ${widget.email}',
                    style: tt.bodyMedium?.copyWith(color: Marca.gris)),
                const SizedBox(height: 22),
                if (_error != null) ...[_mensaje(_error!, ok: false), const SizedBox(height: 16)],
                TextFormField(
                  controller: _pass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Contraseña nueva (mínimo 8 caracteres)', prefixIcon: Icon(Icons.lock_outline_rounded)),
                  validator: (v) => (v == null || v.length < 8) ? 'Mínimo 8 caracteres' : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _pass2,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Repita la contraseña', prefixIcon: Icon(Icons.lock_reset_rounded)),
                  validator: (v) => v != _pass.text ? 'Las contraseñas no coinciden' : null,
                  onFieldSubmitted: (_) => _guardar(),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _enviando || enlaceInvalido ? null : _guardar,
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(46)),
                  child: _enviando
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Text('Guardar contraseña'),
                ),
                const SizedBox(height: 10),
                TextButton(onPressed: () => context.go('/olvide'), child: const Text('Pedir un enlace nuevo')),
              ]),
            ),
    );
  }
}

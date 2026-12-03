import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/brand.dart';
import 'auth_controller.dart';

/// P01 · Inicio de sesión (clínica y portal del paciente).
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _ocultarPassword = true;
  bool _cargando = false;
  String? _error;

  /// Cuentas del DemoSeeder (solo entorno local). Contraseña = SEED_PASSWORD del Backend.
  static const _passwordDemo = 'password';
  static const _cuentasDemo = [
    ('Admin', 'admin@fisioagenda.test', Icons.admin_panel_settings_outlined),
    ('Recepción', 'recepcion@fisioagenda.test', Icons.support_agent_outlined),
    ('Fisio · Ana', 'ana@fisioagenda.test', Icons.medical_services_outlined),
    ('Fisio · Carlos', 'carlos@fisioagenda.test', Icons.medical_services_outlined),
    ('Paciente', 'paciente@fisioagenda.test', Icons.person_outline),
  ];

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      await ref.read(authControllerProvider.notifier).login(_emailCtrl.text.trim(), _passwordCtrl.text);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.mensajeDetallado);
    } catch (e) {
      if (mounted) setState(() => _error = 'No se pudo iniciar sesión. $e');
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  void _usarDemo(String email) {
    _emailCtrl.text = email;
    _passwordCtrl.text = _passwordDemo;
    _submit();
  }

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.sizeOf(context).width;
    final dividido = ancho >= 960;

    final formulario = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: _formulario(context, mostrarLogo: !dividido),
        ),
      ),
    );

    if (!dividido) {
      return Scaffold(backgroundColor: Colors.white, body: SafeArea(child: formulario));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          const Expanded(flex: 5, child: _PanelMarca()),
          Expanded(flex: 4, child: formulario),
        ],
      ),
    );
  }

  Widget _formulario(BuildContext context, {required bool mostrarLogo}) {
    final tt = Theme.of(context).textTheme;
    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (mostrarLogo) ...[
              const Align(alignment: Alignment.centerLeft, child: BrandLogo(size: 44)),
              const SizedBox(height: 36),
            ],
            Text('Bienvenido', style: tt.headlineMedium),
            const SizedBox(height: 6),
            Text('Ingrese con su cuenta para continuar.', style: tt.bodyMedium?.copyWith(color: Marca.gris)),
            const SizedBox(height: 28),
            if (_error != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDECEE),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFF5C2C7)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.error_outline_rounded, color: Marca.error, size: 20),
                    const SizedBox(width: 10),
                    Expanded(child: Text(_error!, style: const TextStyle(color: Color(0xFF8A1C25)))),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            Text('Correo electrónico', style: tt.labelLarge),
            const SizedBox(height: 6),
            TextFormField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(hintText: 'usuario@correo.com', prefixIcon: Icon(Icons.mail_outline_rounded)),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Ingrese su correo';
                if (!v.contains('@')) return 'Correo inválido';
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: Text('Contraseña', style: tt.labelLarge)),
              TextButton(
                onPressed: _cargando ? null : () => context.go('/olvide'),
                style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 24)),
                child: const Text('¿Olvidó su contraseña?'),
              ),
            ]),
            const SizedBox(height: 6),
            TextFormField(
              controller: _passwordCtrl,
              obscureText: _ocultarPassword,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                hintText: '••••••••',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  tooltip: _ocultarPassword ? 'Mostrar' : 'Ocultar',
                  onPressed: () => setState(() => _ocultarPassword = !_ocultarPassword),
                  icon: Icon(_ocultarPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                ),
              ),
              validator: (v) => (v == null || v.isEmpty) ? 'Ingrese su contraseña' : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _cargando ? null : _submit,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              child: _cargando
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Iniciar sesión'),
            ),
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text('¿Es paciente nuevo?', style: tt.bodyMedium?.copyWith(color: Marca.gris)),
                TextButton(
                  onPressed: _cargando ? null : () => context.go('/registro'),
                  style: TextButton.styleFrom(foregroundColor: Marca.magenta),
                  child: const Text('Crear cuenta'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Marca.fondo,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Marca.borde),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.science_outlined, size: 16, color: Marca.gris),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text('Acceso rápido · cuentas de demostración',
                            style: tt.labelMedium?.copyWith(color: Marca.gris)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final (rol, email, icono) in _cuentasDemo)
                        ActionChip(
                          avatar: Icon(icono, size: 16, color: Marca.azul),
                          label: Text(rol),
                          backgroundColor: Colors.white,
                          onPressed: _cargando ? null : () => _usarDemo(email),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Panel izquierdo con la identidad de Fisiokinesis.
class _PanelMarca extends StatelessWidget {
  const _PanelMarca();

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Marca.azulCielo, Marca.azul, Marca.azulProfundo],
          stops: [0, 0.55, 1],
        ),
      ),
      child: Stack(
        children: [
          // Formas decorativas suaves
          Positioned(right: -120, top: -80, child: _Circulo(320, Colors.white.withValues(alpha: 0.08))),
          Positioned(left: -60, bottom: -90, child: _Circulo(260, Colors.white.withValues(alpha: 0.06))),
          Positioned(right: 64, bottom: 120, child: _Circulo(14, Marca.lima)),
          Positioned(right: 96, bottom: 150, child: _Circulo(8, Marca.magenta)),
          Padding(
            padding: const EdgeInsets.all(56),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BrandLogo(size: 46, claro: true),
                const Spacer(),
                Container(width: 44, height: 4, decoration: BoxDecoration(color: Marca.lima, borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 20),
                Text(
                  'Rehabilitación con atención\npersonalizada.',
                  style: tt.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700, height: 1.2),
                ),
                const SizedBox(height: 14),
                Text(
                  'Agenda, expedientes, pagos y seguimiento de cada paciente\nen un solo lugar.',
                  style: tt.bodyLarge?.copyWith(color: Colors.white.withValues(alpha: 0.88), height: 1.5),
                ),
                const SizedBox(height: 36),
                for (final (icono, texto) in const [
                  (Icons.event_available_outlined, 'Reservas en línea sin choques de horario'),
                  (Icons.monitor_heart_outlined, 'Evolución del dolor (EVA) por sesión'),
                  (Icons.insights_outlined, 'Indicadores de ocupación y asistencia'),
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(8)),
                          child: Icon(icono, color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Text(texto, style: tt.bodyMedium?.copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                const Spacer(),
                Text(
                  'Clínica de Fisioterapia · Zona 9, Ciudad de Guatemala',
                  style: tt.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.75)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Circulo extends StatelessWidget {
  const _Circulo(this.diametro, this.color);

  final double diametro;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      Container(width: diametro, height: diametro, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

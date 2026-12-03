import 'package:fisioagenda/core/theme/app_theme.dart';
import 'package:fisioagenda/core/theme/estado_cita_style.dart';
import 'package:fisioagenda/core/widgets/estado_cita_badge.dart';
import 'package:fisioagenda/features/auth/presentation/auth_controller.dart';
import 'package:fisioagenda/features/auth/presentation/login_page.dart';
import 'package:fisioagenda/features/portal/presentation/checkout_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _IdleAuthController extends AuthController {
  @override
  AuthState build() => const AuthState(inicializado: true);
}

void main() {
  testWidgets('LoginPage muestra campos, validación y cuentas demo', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(_IdleAuthController.new),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const LoginPage(),
        ),
      ),
    );

    expect(find.text('FisioAgenda'), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsOneWidget);

    await tester.tap(find.text('Iniciar sesión'));
    await tester.pump();

    expect(find.text('Ingrese su correo'), findsOneWidget);
    expect(find.text('Ingrese su contraseña'), findsOneWidget);
  });

  testWidgets('EstadoCitaBadge combina ícono y etiqueta de estado', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EstadoCitaBadge(estadoCodigo: 'CONFIRMADA'),
        ),
      ),
    );

    expect(find.text('Confirmada'), findsOneWidget);
    expect(find.byIcon(EstadoCita.confirmada.icono), findsOneWidget);
  });

  testWidgets('CheckoutPage muestra aviso MODO DEMOSTRACIÓN', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const CheckoutPage(
            ordenId: 10,
            total: 300,
            numeroOrden: 'ORD-2026-000010',
          ),
        ),
      ),
    );

    expect(find.textContaining('MODO DEMOSTRACIÓN'), findsOneWidget);
    expect(find.text('Pagar Q 300.00'), findsOneWidget);
  });
}

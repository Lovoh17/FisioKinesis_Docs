import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/agenda/presentation/agenda_page.dart';
import '../../features/agenda/presentation/mi_agenda_page.dart';
import '../../features/atencion/presentation/atencion_page.dart';
import '../../features/atencion/presentation/plan_page.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../../features/auth/presentation/contrasena_pages.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/registro_paciente_page.dart';
import '../../features/catalogos/presentation/catalogos_page.dart';
import '../../features/citas/presentation/detalle_cita_page.dart';
import '../../features/citas/presentation/nueva_cita_page.dart';
import '../../features/dashboard/presentation/dashboard_page.dart';
import '../../features/pacientes/presentation/ficha_paciente_page.dart';
import '../../features/pacientes/presentation/pacientes_page.dart';
import '../../features/pagos/presentation/caja_page.dart';
import '../../features/personal/presentation/personal_page.dart';
import '../../features/portal/presentation/checkout_page.dart';
import '../../features/portal/presentation/mis_citas_page.dart';
import '../../features/portal/presentation/mis_ordenes_page.dart';
import '../../features/portal/presentation/reservar_page.dart';
import '../../features/reportes/presentation/auditoria_page.dart';
import '../../features/reportes/presentation/reportes_page.dart';
import '../../features/usuarios/presentation/usuarios_page.dart';
import '../widgets/app_shell.dart';
import '../widgets/loading_view.dart';
import 'role_guard.dart';

class _RouterRefresh extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefresh();
  ref.listen<AuthState>(
    authControllerProvider,
    (_, _) => refreshNotifier.refresh(),
  );
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      return redirectPorRol(
        inicializado: auth.inicializado,
        usuario: auth.usuario,
        location: state.matchedLocation,
      );
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const Scaffold(
          body: LoadingView(mensaje: 'Iniciando FisioAgenda...'),
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (_, _) => const LoginPage(),
      ),
      GoRoute(
        path: '/registro',
        builder: (_, _) => const RegistroPacientePage(),
      ),
      GoRoute(
        path: '/olvide',
        builder: (_, _) => const OlvideContrasenaPage(),
      ),
      GoRoute(
        path: '/restablecer',
        builder: (_, state) => RestablecerContrasenaPage(
          token: state.uri.queryParameters['token'] ?? '',
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(
          location: state.matchedLocation,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (_, _) => const DashboardPage(),
          ),
          GoRoute(
            path: '/agenda',
            builder: (_, _) => const AgendaPage(),
          ),
          GoRoute(
            path: '/mi-agenda',
            builder: (_, _) => const MiAgendaPage(),
          ),
          GoRoute(
            path: '/citas/nueva',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return NuevaCitaPage(
                fisioId: extra?['fisioId'] as int?,
                fecha: extra?['fecha'] as String?,
                inicioSugerido: extra?['inicio'] as String?,
              );
            },
          ),
          GoRoute(
            path: '/citas/:id',
            builder: (_, state) => DetalleCitaPage(
              citaId: int.parse(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/citas/:id/atencion',
            builder: (_, state) => AtencionPage(
              citaId: int.parse(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/pacientes',
            builder: (_, _) => const PacientesPage(),
          ),
          GoRoute(
            path: '/pacientes/:id',
            builder: (_, state) => FichaPacientePage(
              pacienteId: int.parse(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/planes/:id',
            builder: (_, state) => PlanPage(
              planId: int.parse(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/pagos',
            builder: (_, _) => const CajaPage(),
          ),
          GoRoute(
            path: '/personal',
            builder: (_, _) => const PersonalPage(),
          ),
          GoRoute(
            path: '/catalogos',
            builder: (_, _) => const CatalogosPage(),
          ),
          GoRoute(
            path: '/usuarios',
            builder: (_, _) => const UsuariosPage(),
          ),
          GoRoute(
            path: '/reportes',
            builder: (_, _) => const ReportesPage(),
          ),
          GoRoute(
            path: '/auditoria',
            builder: (_, _) => const AuditoriaPage(),
          ),
          GoRoute(
            path: '/portal/citas',
            builder: (_, _) => const MisCitasPage(),
          ),
          GoRoute(
            path: '/portal/reservar',
            builder: (_, _) => const ReservarPage(),
          ),
          GoRoute(
            path: '/portal/ordenes',
            builder: (_, _) => const MisOrdenesPage(),
          ),
          GoRoute(
            path: '/portal/checkout/:ordenId',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return CheckoutPage(
                ordenId: int.parse(state.pathParameters['ordenId']!),
                total: (extra?['total'] as num?)?.toDouble(),
                numeroOrden: extra?['numero'] as String?,
                expiraEn: extra?['expiraEn'] as String?,
              );
            },
          ),
        ],
      ),
    ],
  );
});

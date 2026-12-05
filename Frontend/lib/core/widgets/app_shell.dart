import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/domain/usuario.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../theme/app_theme.dart';
import '../../features/notificaciones/presentation/campana_avisos.dart';
import 'brand.dart';

class _NavItem {
  const _NavItem({
    required this.ruta,
    required this.etiqueta,
    required this.icono,
    required this.iconoActivo,
  });

  final String ruta;
  final String etiqueta;
  final IconData icono;
  final IconData iconoActivo;
}

/// Shell responsivo: barra lateral en escritorio y barra inferior + menú en móvil.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static List<_NavItem> _itemsPara(Usuario u) {
    if (u.esPaciente && !u.esClinica) {
      return const [
        _NavItem(
          ruta: '/portal/citas',
          etiqueta: 'Mis citas',
          icono: Icons.event_note_outlined,
          iconoActivo: Icons.event_note,
        ),
        _NavItem(
          ruta: '/portal/reservar',
          etiqueta: 'Reservar',
          icono: Icons.add_circle_outline,
          iconoActivo: Icons.add_circle,
        ),
        _NavItem(
          ruta: '/portal/ordenes',
          etiqueta: 'Mis pagos',
          icono: Icons.receipt_long_outlined,
          iconoActivo: Icons.receipt_long,
        ),
      ];
    }
    return [
      const _NavItem(
        ruta: '/dashboard',
        etiqueta: 'Inicio',
        icono: Icons.space_dashboard_outlined,
        iconoActivo: Icons.space_dashboard,
      ),
      if (u.esPersonalClinica)
        const _NavItem(
          ruta: '/agenda',
          etiqueta: 'Agenda',
          icono: Icons.calendar_month_outlined,
          iconoActivo: Icons.calendar_month,
        )
      else
        const _NavItem(
          ruta: '/mi-agenda',
          etiqueta: 'Mi agenda',
          icono: Icons.today_outlined,
          iconoActivo: Icons.today,
        ),
      if (u.esPersonalClinica && u.esFisio)
        const _NavItem(
          ruta: '/mi-agenda',
          etiqueta: 'Mi agenda',
          icono: Icons.today_outlined,
          iconoActivo: Icons.today,
        ),
      const _NavItem(
        ruta: '/pacientes',
        etiqueta: 'Pacientes',
        icono: Icons.people_outline,
        iconoActivo: Icons.people,
      ),
      if (u.esPersonalClinica)
        const _NavItem(
          ruta: '/caja',
          etiqueta: 'Caja',
          icono: Icons.point_of_sale_outlined,
          iconoActivo: Icons.point_of_sale,
        ),
      const _NavItem(
        ruta: '/personal',
        etiqueta: 'Personal',
        icono: Icons.badge_outlined,
        iconoActivo: Icons.badge,
      ),
      if (u.esPersonalClinica)
        const _NavItem(
          ruta: '/reportes',
          etiqueta: 'Reportes',
          icono: Icons.insights_outlined,
          iconoActivo: Icons.insights,
        ),
      if (u.esAdmin) ...const [
        _NavItem(
          ruta: '/catalogos',
          etiqueta: 'Catálogos',
          icono: Icons.tune_outlined,
          iconoActivo: Icons.tune,
        ),
        _NavItem(
          ruta: '/usuarios',
          etiqueta: 'Usuarios',
          icono: Icons.manage_accounts_outlined,
          iconoActivo: Icons.manage_accounts,
        ),
        _NavItem(
          ruta: '/auditoria',
          etiqueta: 'Auditoría',
          icono: Icons.history_edu_outlined,
          iconoActivo: Icons.history_edu,
        ),
      ],
    ];
  }

  int _indiceActual(List<_NavItem> items) {
    var mejor = -1;
    var largo = 0;
    for (var i = 0; i < items.length; i++) {
      final r = items[i].ruta;
      if (location.startsWith(r) && r.length > largo) {
        mejor = i;
        largo = r.length;
      }
    }
    return mejor;
  }

  /// Título para rutas que no están en el menú (detalle de cita, ficha, etc.).
  String _tituloRuta(List<_NavItem> items, int index) {
    if (location.startsWith('/citas/nueva')) return 'Nueva cita';
    if (location.endsWith('/atencion')) return 'Atención';
    if (location.startsWith('/citas/')) return 'Detalle de cita';
    if (location.startsWith('/pacientes/')) return 'Ficha del paciente';
    if (location.startsWith('/planes/')) return 'Plan de tratamiento';
    if (location.startsWith('/portal/checkout')) return 'Pago';
    return index >= 0 ? items[index].etiqueta : 'FisioAgenda';
  }

  static String _rolesTexto(Usuario u) {
    const nombres = {
      'ADMIN': 'Administración',
      'RECEPCION': 'Recepción',
      'FISIOTERAPEUTA': 'Fisioterapeuta',
      'PACIENTE': 'Paciente',
    };
    return u.roles.map((r) => nombres[r] ?? r).join(' · ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usuario = ref.watch(authControllerProvider).usuario;
    if (usuario == null) return child;

    final items = _itemsPara(usuario);
    final index = _indiceActual(items);
    final titulo = _tituloRuta(items, index);
    final esDesktop = MediaQuery.sizeOf(context).width >= 980;
    // Las subpantallas (detalle, ficha, atención, pago…) traen su propia barra con "volver"
    final subpagina = index < 0;

    Future<void> salir() => ref.read(authControllerProvider.notifier).logout();

    if (esDesktop) {
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(
              items: items,
              index: index,
              usuario: usuario,
              rolesTexto: _rolesTexto(usuario),
              onSalir: salir,
            ),
            Expanded(
              child: Column(
                children: [
                  if (!subpagina)
                    Container(
                      height: 60,
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(bottom: BorderSide(color: Marca.borde)),
                      ),
                      child: Row(
                        children: [
                          Text(
                            titulo,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontSize: 17),
                          ),
                          const Spacer(),
                          const _HoyChip(),
                          const SizedBox(width: 8),
                          const CampanaAvisos(),
                        ],
                      ),
                    ),
                  Expanded(child: child),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Móvil / tablet estrecho
    final bottomItems = items.take(4).toList();
    final bottomIndex = (index >= 0 && index < bottomItems.length) ? index : 0;
    final usaDrawer = items.length > 4;

    return Scaffold(
      appBar: subpagina
          ? null
          : AppBar(
              titleSpacing: usaDrawer ? 0 : 16,
              title: Row(
                children: [
                  if (!usaDrawer) ...[
                    const BrandMark(size: 28),
                    const SizedBox(width: 10),
                  ],
                  Flexible(
                    child: Text(titulo, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              actions: [
                const CampanaAvisos(),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: PopupMenuButton<String>(
                    tooltip: 'Cuenta',
                    offset: const Offset(0, 44),
                    onSelected: (v) {
                      if (v == 'salir') salir();
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        enabled: false,
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            usuario.nombre,
                            style: const TextStyle(
                              color: Marca.tinta,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(_rolesTexto(usuario)),
                        ),
                      ),
                      const PopupMenuDivider(),
                      const PopupMenuItem(
                        value: 'salir',
                        child: Row(
                          children: [
                            Icon(Icons.logout_rounded, size: 18),
                            SizedBox(width: 10),
                            Text('Cerrar sesión'),
                          ],
                        ),
                      ),
                    ],
                    child: _Avatar(nombre: usuario.nombre, radio: 16),
                  ),
                ),
              ],
            ),
      drawer: usaDrawer
          ? Drawer(
              width: 280,
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
                      child: BrandLogo(size: 38),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(12),
                        children: [
                          for (var i = 0; i < items.length; i++)
                            _NavTile(
                              item: items[i],
                              activo: i == index,
                              onTap: () {
                                Navigator.pop(context);
                                context.go(items[i].ruta);
                              },
                            ),
                        ],
                      ),
                    ),
                    const Divider(),
                    _UsuarioTile(
                      usuario: usuario,
                      rolesTexto: _rolesTexto(usuario),
                      onSalir: salir,
                    ),
                  ],
                ),
              ),
            )
          : null,
      body: child,
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Marca.borde)),
        ),
        child: NavigationBar(
          selectedIndex: bottomIndex,
          onDestinationSelected: (i) => context.go(bottomItems[i].ruta),
          destinations: [
            for (final item in bottomItems)
              NavigationDestination(
                icon: Icon(item.icono),
                selectedIcon: Icon(item.iconoActivo),
                label: item.etiqueta,
              ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.items,
    required this.index,
    required this.usuario,
    required this.rolesTexto,
    required this.onSalir,
  });

  final List<_NavItem> items;
  final int index;
  final Usuario usuario;
  final String rolesTexto;
  final VoidCallback onSalir;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 252,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Marca.borde)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 22, 22, 22),
            child: BrandLogo(size: 38),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
            child: Text(
              'MENÚ',
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: Marca.grisClaro, letterSpacing: 1.4),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (var i = 0; i < items.length; i++)
                  _NavTile(
                    item: items[i],
                    activo: i == index,
                    onTap: () => context.go(items[i].ruta),
                  ),
              ],
            ),
          ),
          const Divider(),
          _UsuarioTile(
            usuario: usuario,
            rolesTexto: rolesTexto,
            onSalir: onSalir,
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.activo,
    required this.onTap,
  });

  final _NavItem item;
  final bool activo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: activo ? Marca.azulTenue : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                Icon(
                  activo ? item.iconoActivo : item.icono,
                  size: 20,
                  color: activo ? Marca.azul : Marca.gris,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.etiqueta,
                    style: TextStyle(
                      color: activo ? Marca.azulProfundo : Marca.tinta,
                      fontWeight: activo ? FontWeight.w700 : FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
                if (activo)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Marca.magenta,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UsuarioTile extends StatelessWidget {
  const _UsuarioTile({
    required this.usuario,
    required this.rolesTexto,
    required this.onSalir,
  });

  final Usuario usuario;
  final String rolesTexto;
  final VoidCallback onSalir;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 14),
      child: Row(
        children: [
          _Avatar(nombre: usuario.nombre),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  usuario.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tt.labelLarge,
                ),
                // QA AD-09: roles completos en dos líneas, con tooltip por si acaso
                Tooltip(
                  message: rolesTexto,
                  child: Text(
                    rolesTexto,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: tt.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: onSalir,
            icon: const Icon(Icons.logout_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.nombre, this.radio = 18});

  final String nombre;
  final double radio;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radio,
      backgroundColor: Marca.magentaTenue,
      child: Text(
        iniciales(nombre),
        style: TextStyle(
          color: Marca.magenta,
          fontWeight: FontWeight.w700,
          fontSize: radio * 0.75,
        ),
      ),
    );
  }
}

class _HoyChip extends StatelessWidget {
  const _HoyChip();

  static const _dias = [
    'lunes',
    'martes',
    'miércoles',
    'jueves',
    'viernes',
    'sábado',
    'domingo',
  ];
  static const _meses = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre',
  ];

  @override
  Widget build(BuildContext context) {
    // Guatemala: UTC-6 fijo
    final gt = DateTime.now().toUtc().subtract(const Duration(hours: 6));
    final texto =
        '${_dias[gt.weekday - 1]} ${gt.day} de ${_meses[gt.month - 1]}';
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.calendar_today_outlined, size: 15, color: Marca.gris),
        const SizedBox(width: 6),
        Text(texto, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

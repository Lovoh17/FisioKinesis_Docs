import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Isotipo: cuadro redondeado azul con un punto magenta (eco del logo de Fisiokinesis).
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Marca.azulCielo, Marca.azul],
              ),
              borderRadius: BorderRadius.circular(size * 0.28),
            ),
            alignment: Alignment.center,
            child: Icon(Icons.accessibility_new_rounded, color: Colors.white, size: size * 0.6),
          ),
          Positioned(
            right: size * 0.1,
            top: size * 0.1,
            child: Container(
              width: size * 0.2,
              height: size * 0.2,
              decoration: BoxDecoration(
                color: Marca.magenta,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: size * 0.04),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Logotipo "Fisio·kinesis" con los colores de la clínica + nombre del sistema.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 36, this.mostrarSistema = true, this.claro = false});

  final double size;
  final bool mostrarSistema;

  /// true = sobre fondo de color (texto blanco).
  final bool claro;

  @override
  Widget build(BuildContext context) {
    final fs = size * 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BrandMark(size: size),
        SizedBox(width: size * 0.3),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(children: [
                TextSpan(text: 'Fisio', style: TextStyle(color: claro ? Colors.white : Marca.magenta)),
                TextSpan(text: 'kinesis', style: TextStyle(color: claro ? Colors.white : Marca.azul)),
              ]),
              style: TextStyle(fontSize: fs, fontWeight: FontWeight.w800, letterSpacing: -0.3, height: 1.05),
            ),
            if (mostrarSistema)
              Text(
                'FisioAgenda',
                style: TextStyle(
                  fontSize: fs * 0.52,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: claro ? Colors.white.withValues(alpha: 0.85) : Marca.gris,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Encabezado de página: título, subtítulo opcional y acciones a la derecha.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.titulo, this.subtitulo, this.acciones = const []});

  final String titulo;
  final String? subtitulo;
  final List<Widget> acciones;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final textos = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(titulo, style: tt.headlineSmall),
        if (subtitulo != null) ...[
          const SizedBox(height: 2),
          Text(subtitulo!, style: tt.bodyMedium?.copyWith(color: Marca.gris)),
        ],
      ],
    );
    return LayoutBuilder(builder: (context, c) {
      if (acciones.isEmpty) return textos;
      if (c.maxWidth < 560) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [textos, const SizedBox(height: 12), Wrap(spacing: 8, runSpacing: 8, children: acciones)],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [Expanded(child: textos), Wrap(spacing: 8, runSpacing: 8, children: acciones)],
      );
    });
  }
}

/// Tarjeta de indicador minimalista: etiqueta, valor grande y detalle.
class KpiCard extends StatelessWidget {
  const KpiCard({
    super.key,
    required this.titulo,
    required this.valor,
    this.detalle,
    required this.icono,
    this.color = Marca.azul,
    this.onTap,
  });

  final String titulo;
  final String valor;
  final String? detalle;
  final IconData icono;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(titulo, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: tt.labelMedium?.copyWith(color: Marca.gris, fontWeight: FontWeight.w600)),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                    child: Icon(icono, size: 16, color: color),
                  ),
                ],
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(valor, style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.5)),
              ),
              if (detalle != null)
                Text(detalle!, maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tarjeta con título de sección y acción opcional.
class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.titulo, this.accion, required this.child, this.padding = const EdgeInsets.all(18)});

  final String titulo;
  final Widget? accion;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(titulo, style: Theme.of(context).textTheme.titleMedium)),
                ?accion,
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

/// Contenedor de página con ancho máximo y márgenes consistentes.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.children, this.maxWidth = 1200, this.onRefresh});

  final List<Widget> children;
  final double maxWidth;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.sizeOf(context).width;
    final pad = ancho < 600 ? 16.0 : 28.0;
    final lista = ListView(
      padding: EdgeInsets.fromLTRB(pad, pad, pad, pad + 16),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
          ),
        ),
      ],
    );
    return onRefresh == null ? lista : RefreshIndicator(onRefresh: onRefresh!, child: lista);
  }
}

/// Iniciales para avatares.
String iniciales(String nombre) {
  final partes = nombre.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty && p != 'Lic.').toList();
  if (partes.isEmpty) return '?';
  return (partes.first[0] + (partes.length > 1 ? partes[1][0] : '')).toUpperCase();
}

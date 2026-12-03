import 'package:material_ui/material_ui.dart';

/// Paleta de Fisiokinesis (tomada del logo y del sitio fisiokinesis.com.gt):
/// azul cielo ("kinesis"), magenta ("Fisio") y verde lima como acento.
/// Los tonos "profundos" existen para cumplir contraste AA con texto blanco.
abstract final class Marca {
  // Colores de marca
  static const azulCielo = Color(0xFF6EC2EE);
  static const azul = Color(0xFF1478B4); // primario: botones, enlaces, selección
  static const azulProfundo = Color(0xFF0C5A88);
  static const magenta = Color(0xFFD8066B); // acento: logo, CTA secundarios, alertas suaves
  static const lima = Color(0xFFC7D319); // acento puntual (detalles, éxito)
  static const limaProfundo = Color(0xFF6E7A00);

  // Neutros
  static const tinta = Color(0xFF1E2A35); // texto principal
  static const gris = Color(0xFF5E6B77); // texto secundario
  static const grisClaro = Color(0xFF94A0AB);
  static const borde = Color(0xFFE2E8EE);
  static const bordeSuave = Color(0xFFEEF2F5);
  static const fondo = Color(0xFFF6F8FA);
  static const superficie = Colors.white;

  // Estados semánticos
  static const exito = Color(0xFF2E8540);
  static const aviso = Color(0xFFB86E00);
  static const error = Color(0xFFC62E3A);

  static const azulTenue = Color(0xFFEAF5FC); // fondos de selección / chips
  static const magentaTenue = Color(0xFFFCE8F1);
  static const limaTenue = Color(0xFFF6F8DC);
}

abstract final class AppTheme {
  static const double radio = 12;

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: Marca.azul,
      brightness: Brightness.light,
    ).copyWith(
      primary: Marca.azul,
      onPrimary: Colors.white,
      primaryContainer: Marca.azulTenue,
      onPrimaryContainer: Marca.azulProfundo,
      secondary: Marca.magenta,
      onSecondary: Colors.white,
      secondaryContainer: Marca.magentaTenue,
      onSecondaryContainer: const Color(0xFF8A0444),
      tertiary: Marca.limaProfundo,
      onTertiary: Colors.white,
      tertiaryContainer: Marca.limaTenue,
      onTertiaryContainer: const Color(0xFF454D00),
      error: Marca.error,
      surface: Marca.superficie,
      onSurface: Marca.tinta,
      onSurfaceVariant: Marca.gris,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: Marca.fondo,
      surfaceContainer: const Color(0xFFF1F4F7),
      surfaceContainerHigh: const Color(0xFFECF0F3),
      surfaceContainerHighest: const Color(0xFFE6EBEF),
      outline: const Color(0xFFC5CED6),
      outlineVariant: Marca.borde,
    );

    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    final tt = base.textTheme.apply(bodyColor: Marca.tinta, displayColor: Marca.tinta);
    final textTheme = tt.copyWith(
      headlineMedium: tt.headlineMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.4),
      headlineSmall: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.3),
      titleLarge: tt.titleLarge?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.2),
      titleMedium: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      titleSmall: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      labelLarge: tt.labelLarge?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.1),
      bodyMedium: tt.bodyMedium?.copyWith(height: 1.4),
      bodySmall: tt.bodySmall?.copyWith(color: Marca.gris, height: 1.35),
    );

    final redondo = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radio));
    final redondoBoton = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));

    return base.copyWith(
      textTheme: textTheme,
      scaffoldBackgroundColor: Marca.fondo,
      dividerTheme: const DividerThemeData(color: Marca.bordeSuave, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Marca.tinta,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleMedium?.copyWith(fontSize: 17),
        shape: const Border(bottom: BorderSide(color: Marca.borde)),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radio),
          side: const BorderSide(color: Marca.borde),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        labelStyle: const TextStyle(color: Marca.gris),
        floatingLabelStyle: const TextStyle(color: Marca.azul, fontWeight: FontWeight.w600),
        prefixIconColor: Marca.grisClaro,
        suffixIconColor: Marca.grisClaro,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Marca.borde)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Marca.borde)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Marca.azul, width: 1.6)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Marca.error)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: Marca.azul,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFDCE3E9),
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: redondoBoton,
          textStyle: textTheme.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Marca.azul,
          minimumSize: const Size(0, 44),
          shape: redondoBoton,
          side: const BorderSide(color: Marca.borde),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Marca.tinta,
          backgroundColor: Colors.white,
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          side: const BorderSide(color: Marca.borde),
          shape: redondoBoton,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: Marca.azul, shape: redondoBoton, textStyle: textTheme.labelLarge),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: Marca.gris),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Marca.azul,
        foregroundColor: Colors.white,
        elevation: 1,
        shape: StadiumBorder(),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Marca.fondo,
        selectedColor: Marca.azulTenue,
        checkmarkColor: Marca.azul,
        side: const BorderSide(color: Marca.borde),
        labelStyle: textTheme.labelMedium?.copyWith(color: Marca.tinta),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(color: Marca.azulProfundo),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          side: const WidgetStatePropertyAll(BorderSide(color: Marca.borde)),
          shape: WidgetStatePropertyAll(redondoBoton),
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Marca.azulTenue : Colors.white,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Marca.azulProfundo : Marca.tinta,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 64,
        indicatorColor: Marca.azulTenue,
        indicatorShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(color: s.contains(WidgetState.selected) ? Marca.azul : Marca.gris, size: 22),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => textTheme.labelSmall?.copyWith(
            color: s.contains(WidgetState.selected) ? Marca.azul : Marca.gris,
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: Colors.white,
        indicatorColor: Marca.azulTenue,
        selectedIconTheme: const IconThemeData(color: Marca.azul),
        unselectedIconTheme: const IconThemeData(color: Marca.gris),
      ),
      drawerTheme: const DrawerThemeData(backgroundColor: Colors.white, surfaceTintColor: Colors.transparent),
      listTileTheme: ListTileThemeData(
        iconColor: Marca.gris,
        selectedColor: Marca.azul,
        selectedTileColor: Marca.azulTenue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: textTheme.titleLarge,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Marca.tinta,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
        shape: redondoBoton,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: Marca.azul,
        unselectedLabelColor: Marca.gris,
        indicatorColor: Marca.azul,
        dividerColor: Marca.borde,
        labelStyle: textTheme.labelLarge,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: Marca.azul,
        linearTrackColor: Marca.azulTenue,
        circularTrackColor: Colors.transparent,
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: Marca.azul,
        inactiveTrackColor: Marca.azulTenue,
        thumbColor: Marca.azul,
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Marca.azul : null),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Marca.azul : null),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      dataTableTheme: DataTableThemeData(
        headingTextStyle: textTheme.labelMedium?.copyWith(color: Marca.gris, fontWeight: FontWeight.w600),
        dividerThickness: 1,
      ),
      expansionTileTheme: const ExpansionTileThemeData(
        shape: Border(),
        collapsedShape: Border(),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: Marca.tinta, borderRadius: BorderRadius.circular(6)),
      ),
      cardColor: Colors.white,
      shadowColor: const Color(0x14000000),
    ).copyWith(
      // Formas consistentes en menús
      popupMenuTheme: PopupMenuThemeData(color: Colors.white, surfaceTintColor: Colors.transparent, shape: redondo),
      menuTheme: const MenuThemeData(style: MenuStyle(backgroundColor: WidgetStatePropertyAll(Colors.white))),
    );
  }
}

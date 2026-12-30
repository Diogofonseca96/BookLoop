import 'package:material_ui/material_ui.dart';

// cores da opção B · Floresta (Figma)
const _principal = Color(0xFF0F4A23);
const _sobrePrincipal = Color(0xFFFCF3D9);
const _destaque = Color(0xFF9CC048);
const _destaqueSuave = Color(0xFFEAF3D6);
const _textoDestaque = Color(0xFF3D5A12);
const _texto = Color(0xFF1C2B22);
const _textoSecundario = Color(0xFF4F5E52);
const _fundo = Color(0xFFFFFFFF);
const _superficie = Color(0xFFFBF4E2);
const _botao = Color(0xFFF1F4EC);
const _contorno = Color(0xFFD6DCCB);
const _erro = Color(0xFFB3261E);

// tema da app, usado no main.dart
final temaFloresta = ThemeData(
  colorScheme: const ColorScheme(
    brightness: Brightness.light,
    primary: _principal,
    onPrimary: _sobrePrincipal,
    secondary: _destaque,
    onSecondary: _texto,
    secondaryContainer: _destaqueSuave,
    onSecondaryContainer: _textoDestaque,
    error: _erro,
    onError: Colors.white,
    surface: _fundo,
    onSurface: _texto,
    onSurfaceVariant: _textoSecundario,
    surfaceContainer: _superficie,
    surfaceContainerHigh: _botao,
    outline: _contorno,
  ),
  scaffoldBackgroundColor: _fundo,

  // barras de cima e de baixo em creme
  appBarTheme: const AppBarTheme(
    backgroundColor: _superficie,
    foregroundColor: _texto,
  ),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: _superficie,
    indicatorColor: _destaqueSuave,
  ),
);
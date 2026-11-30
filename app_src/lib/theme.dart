import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BomokoColors {
  static const bg = Color(0xFF000814);
  static const blue = Color(0xFF0A2E7A);
  static const blueDark = Color(0xFF061B4A);
  static const yellow = Color(0xFFFFC414);
  static const white = Colors.white;
  static const green = Color(0xFF17C964);
  static const red = Color(0xFFE53935);
}

ThemeData bomokoTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: BomokoColors.bg,
    primaryColor: BomokoColors.blue,
    colorScheme: base.colorScheme.copyWith(
      primary: BomokoColors.blue,
      secondary: BomokoColors.yellow,
      surface: BomokoColors.blueDark,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(base.textTheme)
        .apply(bodyColor: Colors.white, displayColor: Colors.white),
    appBarTheme: const AppBarTheme(
      backgroundColor: BomokoColors.bg,
      elevation: 0,
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: BomokoColors.yellow,
        foregroundColor: BomokoColors.blueDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: BomokoColors.blue,
      unselectedItemColor: Colors.black45,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
    ),
  );
}

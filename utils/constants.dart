import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

const preloader = Center(child: CircularProgressIndicator(color: Color(0xFF6F2EA8)));
const formSpacer = SizedBox(width: 16, height: 16);
const formPadding = EdgeInsets.symmetric(vertical: 20, horizontal: 16);
const unexpectedErrorMessage = 'Unexpected error occurred.';

// Primary:   #6F2EA8  Deep Purple (amethyst accent)
// Background:#130420  Obsidian (dark void)
// Surface:   #2A123F  Imperial Violet

final appTheme = ThemeData.dark().copyWith(
  primaryColorDark: const Color(0xFF481F6F),
  appBarTheme: const AppBarTheme(
    elevation: 1,
    backgroundColor: Color(0xFF130420),
    iconTheme: IconThemeData(color: Color(0xFFF1EDF7)),
    titleTextStyle: TextStyle(
      color: Color(0xFFF1EDF7),
      fontSize: 18,
    ),
  ),
  primaryColor: const Color(0xFF6F2EA8),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: const Color(0xFF6F2EA8),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: const Color(0xFFF1EDF7),
      backgroundColor: const Color(0xFF6F2EA8),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    floatingLabelStyle: const TextStyle(
      color: Color(0xFF6F2EA8),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Color(0xFF481F6F),
        width: 2,
      ),
    ),
    focusColor: const Color(0xFF6F2EA8),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Color(0xFF6F2EA8),
        width: 2,
      ),
    ),
  ),
);

extension ShowSnackBar on BuildContext {
  void showSnackBar({
    required String message,
    Color backgroundColor = const Color(0xFF2A123F),
  }) {
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
    ));
  }

  void showErrorSnackBar({required String message}) {
    showSnackBar(message: message, backgroundColor: Colors.red);
  }
}
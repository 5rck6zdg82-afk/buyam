import 'package:flutter/material.dart';

ThemeData buildLightTheme() => ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF2962FF),
      brightness: Brightness.light,
    );

ThemeData buildDarkTheme() => ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF82B1FF),
      brightness: Brightness.dark,
    );

import 'package:flutter/material.dart';
import 'package:whatsapp_messenger/common/extension/custome_theme_extension.dart';
import 'package:whatsapp_messenger/common/utils/coloors.dart';

ThemeData darkTheme() {
  final ThemeData base = ThemeData
      .dark(); //final: indica que la variable no puede recibir otra asignación después de inicializarse.
  return base.copyWith(
      scaffoldBackgroundColor: Coloors.backgrounDark,
      extensions: [
        CustomeThemeExtension.darktMode,
      ],
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
        backgroundColor: Coloors.greenDark,
        foregroundColor: Coloors.backgrounDark,
        splashFactory: NoSplash.splashFactory,
        elevation: 0,
        shadowColor: Colors.transparent,
      )));
}

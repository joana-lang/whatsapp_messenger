import 'package:flutter/material.dart';

import '../utils/coloors.dart';

//Describir colores para luego usarlos en nuestro widget

extension ExtendedTheme on BuildContext {
  CustomeThemeExtension get theme {
    return Theme.of(this).extension<CustomeThemeExtension>()!;
  }
}

class CustomeThemeExtension extends ThemeExtension<CustomeThemeExtension> {
  static var lightMode = const CustomeThemeExtension(
      circleImageColor: Color(0xFF25D366),
      greyColor: Coloors.greyLight,
      blueColor: Coloors.blueLight,
      langBtnBgColor: Color(0xFFF7F8FA),
      langBtnHighlightColor: Color(0xFFE8E8ED),
      authAppbarTextColor: Coloors.greenLight);
  static var darktMode = const CustomeThemeExtension(
    circleImageColor: Coloors.greenDark,
    greyColor: Coloors.greyDark,
    blueColor: Coloors.blueDark,
    langBtnBgColor: Color(0xFF182229),
    langBtnHighlightColor: Color(0xFF09141A),
    authAppbarTextColor: Color(0xFFE9EDEF),
  );
  final Color? circleImageColor;
  final Color? greyColor;
  final Color? blueColor;
  final Color? langBtnBgColor;
  final Color? langBtnHighlightColor;
  final Color? authAppbarTextColor;

  const CustomeThemeExtension({
    this.circleImageColor,
    this.greyColor,
    this.blueColor,
    this.langBtnBgColor, //Fondo de los botones de idioma.
    this.langBtnHighlightColor, //Color de resaltado de los botones de idioma.
    this.authAppbarTextColor,
  });

  @override
  ThemeExtension<CustomeThemeExtension> copyWith({
    Color? circleImageColor,
    Color? greyColor,
    Color? blueColor,
    Color? langBtnBgColor,
    Color? langBtnHighlightColor,
    Color? autAppbarTextColor,
  }) {
    return CustomeThemeExtension(
      circleImageColor: circleImageColor ??
          this.circleImageColor, //Si recibimos un nuevo color, utilizamos ese color, Si no recibimos uno, conservamos el color que ya tenía el tema.
      greyColor: greyColor ?? this.greyColor,
      blueColor: blueColor ?? this.blueColor,
      langBtnBgColor: langBtnBgColor ?? this.langBtnBgColor,
      authAppbarTextColor: autAppbarTextColor ?? this.authAppbarTextColor,
      langBtnHighlightColor:
          langBtnHighlightColor ?? this.langBtnHighlightColor,
    );
  }

  @override
  ThemeExtension<CustomeThemeExtension> lerp(
      covariant ThemeExtension<CustomeThemeExtension>? other, double t) {
    if (other is! CustomeThemeExtension) return this;
    return CustomeThemeExtension(
      circleImageColor: Color.lerp(circleImageColor, other.circleImageColor, t),
      blueColor: Color.lerp(blueColor, other.blueColor, t),
      greyColor: Color.lerp(greyColor, other.greyColor, t),
      langBtnBgColor: Color.lerp(langBtnBgColor, other.langBtnBgColor, t),
      authAppbarTextColor:
          Color.lerp(authAppbarTextColor, other.authAppbarTextColor, t),
      langBtnHighlightColor:
          Color.lerp(langBtnHighlightColor, other.langBtnHighlightColor, t),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import 'light_colors.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(),
  scaffoldBackgroundColor: Color(0xFFF5F5F5),
  primaryColor: LightColors.primaryColor,
  // appBarTheme: AppBarTheme(
  //   backgroundColor: Color(0xFFF6F7F9),
  //   iconTheme: IconThemeData(color: Color(0xFF161F1B)),
  //   titleTextStyle: TextStyle(color: Color(0xFF161F1B), fontSize: 20),
  //   centerTitle: true,
  // ),
  // switchTheme: SwitchThemeData(
  //   trackColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return Color(0xFF15B86C);
  //     }
  //     return Colors.white;
  //   }),
  //   thumbColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return Colors.white;
  //     }
  //     return Color(0xFF9E9E9E);
  //   }),
  //   trackOutlineColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return Colors.transparent;
  //     }
  //     return Color(0xFF9E9E9E);
  //   }),
  //   trackOutlineWidth: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return 0;
  //     }
  //     return 2;
  //   }),
  // ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: LightColors.primaryColor,
      foregroundColor: Color(0xFFFFFCFC),
      textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight(400)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: LightColors.primaryColor),
  ),
  // floatingActionButtonTheme: FloatingActionButtonThemeData(
  //   backgroundColor: Color(0xFF15B86C),
  //   foregroundColor: Color(0xFFFFFCFC),
  //   extendedTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight(500)),
  // ),
  // textTheme: TextTheme(
  //   displaySmall: TextStyle(
  //     color: Color(0xFF161F1B),
  //     fontSize: 24,
  //     fontWeight: FontWeight(400),
  //   ),
  //   displayMedium: TextStyle(
  //     color: Color(0xFF161F1B),
  //     fontSize: 28,
  //     fontWeight: FontWeight(400),
  //   ),
  //   displayLarge: TextStyle(
  //     color: Color(0xFF161F1B),
  //     fontSize: 32,
  //     fontWeight: FontWeight(400),
  //   ),
  //   titleSmall: TextStyle(
  //     color: Color(0xFF3A4640),
  //     fontSize: 14,
  //     fontWeight: FontWeight(400),
  //   ),
  //   titleMedium: TextStyle(
  //     color: Color(0xFF161F1B),
  //     fontSize: 16,
  //     fontWeight: FontWeight(400),
  //   ),
  //   //For Done Task
  //   titleLarge: TextStyle(
  //     color: Color(0xFF6A6A6A),
  //     fontSize: 16,
  //     fontWeight: FontWeight.w400,
  //     decoration: TextDecoration.lineThrough,
  //     decorationColor: Color(0xFF49454F),
  //     overflow: TextOverflow.ellipsis,
  //   ),
  //   labelSmall: TextStyle(
  //     color: Color(0xFF161F1B),
  //     fontSize: 20,
  //     fontWeight: FontWeight.w400,
  //   ),
  //   labelMedium: TextStyle(color: Colors.black, fontSize: 16),
  // ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFFFFFFFF),
    hintStyle: TextStyle(
      color: Color(0xFF9E9E9E),
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: Colors.red, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.zero,
    ),

    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 1, color: Color(0xFFD1DAD6)),
      borderRadius: BorderRadius.zero,
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.zero,
    ),
  ),
  // checkboxTheme: CheckboxThemeData(
  //   side: BorderSide(color: Color(0xFFD1DAD6), width: 2),
  //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  // ),
  // iconTheme: IconThemeData(color: Color(0xFF161F1B)),
  // listTileTheme: ListTileThemeData(
  //   titleTextStyle: TextStyle(
  //     color: Color(0xFF161F1B),
  //     fontSize: 16,
  //     fontWeight: FontWeight.w400,
  //   ),
  // ),
  // dividerTheme: DividerThemeData(color: Color(0xFFD1DAD6)),
  // textSelectionTheme: TextSelectionThemeData(
  //   cursorColor: Colors.black,
  //   selectionColor: Colors.black12,
  //   selectionHandleColor: Colors.green,
  // ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: LightColors.backgroundColor,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: LightColors.primaryColor,
    unselectedItemColor: Color(0xFF363636),
    showUnselectedLabels: true,
  ),
  // // splashFactory: NoSplash.splashFactory,
  // popupMenuTheme: PopupMenuThemeData(
  //   color: Color(0xFFF6F7F9),
  //   elevation: 2,
  //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  //   labelTextStyle: WidgetStateProperty.all(
  //     TextStyle(
  //       color: Color(0xFF161F1B),
  //       fontSize: 18,
  //       fontWeight: FontWeight(400),
  //     ),
  //   ),
  // ),
);

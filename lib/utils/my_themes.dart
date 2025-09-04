import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";

class MyThemes {
  static ThemeData get lightTheme => ThemeData(
    hintColor: Colors.black,
    shadowColor: const Color.fromARGB(255, 2, 157, 234),
    canvasColor: const Color.fromARGB(255, 0, 86, 235),
    focusColor: Colors.blueAccent,
    splashColor: const Color.fromARGB(255, 0, 60, 163),
    hoverColor: const Color.fromARGB(255, 106, 186, 251),
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightGrey,
    textTheme: GoogleFonts.latoTextTheme(),
  );
  static ThemeData get darkTheme => ThemeData(
    hintColor: Colors.white,
    shadowColor: const Color.fromARGB(255, 107, 14, 237),
    canvasColor: const Color.fromARGB(255, 118, 94, 255),
    focusColor: const Color.fromARGB(255, 152, 93, 255),
    splashColor: const Color.fromARGB(255, 93, 65, 255),
    hoverColor: const Color.fromARGB(255, 193, 162, 247),

    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkGrey,
    textTheme: GoogleFonts.latoTextTheme(),
  );

  static Color lightGrey = const Color.fromARGB(255, 222, 222, 222);
  static Color darkGrey = const Color.fromARGB(255, 19, 19, 19);
}

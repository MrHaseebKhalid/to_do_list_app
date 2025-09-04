import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:to_do_list/pages/main_page.dart";
import "package:to_do_list/pages/settings_page.dart";
import "package:to_do_list/utils/my_routes.dart";
import "package:to_do_list/utils/my_themes.dart";

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => TaskProvider(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     return Selector<TaskProvider, ThemeMode>(
      selector: (context, provider) => provider.themedata,
      builder: (context, newTheme, child) {
        return MaterialApp(
          themeMode: newTheme,
          theme: MyThemes.lightTheme,
          darkTheme: MyThemes.darkTheme,
          debugShowCheckedModeBanner: false,
          initialRoute: MyRoutes.mainRoute,
          routes: {
            MyRoutes.mainRoute: (context) => MainPage(),
            MyRoutes.settingsRoute: (context) => MySettingsPage(),
          },
        );
      },
    );
  }
}

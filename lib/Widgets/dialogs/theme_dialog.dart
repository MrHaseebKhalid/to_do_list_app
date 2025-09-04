import "dart:async";

import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:velocity_x/velocity_x.dart";

class MYThemeDialog extends StatefulWidget {
  const MYThemeDialog({super.key});

  @override
  State<MYThemeDialog> createState() => _MYThemeDialogState();
}

class _MYThemeDialogState extends State<MYThemeDialog> {
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<TaskProvider>(context);
    return AlertDialog(
      title: Text("Choose Personal Theme"),
      titleTextStyle: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
        fontWeight: FontWeight.bold,
        color: context.theme.canvasColor,
        fontSize: 22.0,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RadioListTile(
            shape: RoundedRectangleBorder(),
            value: myProvider.theme,

            groupValue: "light",
            onChanged: (value) {
              Timer(Duration(milliseconds: 200), () {
                myProvider.changeTheme(ThemeMode.light, "light");
                Navigator.pop(context);
              });
            },
            title: Text(
              "Light",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0),
            ),
          ),
          RadioListTile(
            value: myProvider.theme,
            groupValue: "dark",
            onChanged: (value) {
              Timer(Duration(milliseconds: 200), () {
                myProvider.changeTheme(ThemeMode.dark, "dark");
                Navigator.pop(context);
              });
            },
            title: Text(
              "Dark",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0),
            ),
          ),
          RadioListTile(
            value: myProvider.theme,
            groupValue: "system",
            onChanged: (value) {
              Timer(Duration(milliseconds: 200), () {
                myProvider.changeTheme(ThemeMode.system, "system");
                Navigator.pop(context);
              });
            },
            title: Text(
              "System",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17.0),
            ),
          ),
        ],
      ),
    );
  }
}

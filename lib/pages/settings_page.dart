import "dart:async";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";
import "package:to_do_list/Widgets/dialogs/theme_dialog.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:to_do_list/utils/my_routes.dart";
import "package:velocity_x/velocity_x.dart";

class MySettingsPage extends StatefulWidget {
  const MySettingsPage({super.key});

  @override
  State<MySettingsPage> createState() => _MySettingsPageState();
}

class _MySettingsPageState extends State<MySettingsPage> {
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<TaskProvider>(context);
    return Scaffold(
      body: Column(
        children: [
          20.heightBox,
          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),
          ),
          Hero(
            tag: MyRoutes.settingsRoute,
            child: Icon(
              Icons.settings,
              size: 120.0,
              color: context.theme.splashColor,
            ),
          ),
          30.heightBox,
          Divider(color: context.theme.focusColor),
          20.heightBox,

          Column(
            spacing: 12.0,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(12.0),
                onTap: () {
                  Timer(Duration(milliseconds: 200), () {
                    showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (context) {
                        return PopScope(canPop: false, child: MYThemeDialog());
                      },
                    );
                  });
                },
                child: Card(
                  color: context.theme.focusColor,
                  child: ListTile(
                    leading: Icon(Icons.color_lens_outlined),
                    title: "Theme".text.bold.xl2.make(),
                    trailing: "${myProvider.theme.capitalized}Mode".text.bold.xl
                        .make(),
                  ),
                ).wh(390, 60),
              ),
              InkWell(
                borderRadius: BorderRadius.circular(12.0),
                onTap: () {
                  Timer(Duration(milliseconds: 200), () {
                    showAboutDialog(
                      context: context,
                      applicationName: "To-do List",
                      applicationVersion: "1.0.0",
                      applicationLegalese:
                          "© 2025 Haseeb Khalid. All rights reserved.",
                    );
                  });
                },
                child: Card(
                  color: context.theme.focusColor,
                  child: "About".text.bold
                      .color(context.theme.hintColor)
                      .center
                      .xl3
                      .make()
                      .pOnly(top: 8.0),
                ).wh(390, 60),
              ),
            ],
          ),
          200.heightBox,
          Align(
            alignment: Alignment.bottomCenter,
            child: RichText(
              text: TextSpan(
                children: [
                  WidgetSpan(child: Icon(Icons.person, size: 21.0)),
                  TextSpan(
                    text: "Developed by :",
                    style: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
                      fontSize: 15.0,
                      color: context.theme.hintColor,
                    ),
                  ),
                ],
              ),
            ).pOnly(right: 150),
          ),
          Text(
            "Haseeb Khalid",
            style: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
              color: context.theme.hintColor,
            ),
          ).pOnly(left: 90),
        ],
      ).p32(),
    );
  }
}

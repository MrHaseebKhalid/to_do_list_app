import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:to_do_list/utils/my_routes.dart";
import "package:velocity_x/velocity_x.dart";

class MainHeader extends StatefulWidget {
  const MainHeader({super.key});

  @override
  State<MainHeader> createState() => _MainHeaderState();
}

class _MainHeaderState extends State<MainHeader> {
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<TaskProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        55.heightBox,

        Row(
          children: [
            "To-do List".text
                .size(50.0)
                .bold
                .color(context.theme.focusColor)
                .make(),
            40.widthBox,
            Hero(
              tag: MyRoutes.settingsRoute,
              child: IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, MyRoutes.settingsRoute);
                },
                icon: Icon(
                  Icons.settings,
                  color: context.theme.splashColor,
                  size: 30.0,
                ),
              ),
            ),
          ],
        ),
        5.heightBox,
        (myProvider.theme == "light")
            ? "Start Day with To-do , End on Acheivements".text
                  .size(16)
                  .semiBold
                  .color(context.theme.focusColor)
                  .make()
            : "Save Time, Achieve Goals, only by To-do App".text
                  .size(16)
                  .semiBold
                  .color(context.theme.focusColor)
                  .make(),
        30.heightBox,
      ],
    );
  }
}

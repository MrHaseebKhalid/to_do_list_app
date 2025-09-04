import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:velocity_x/velocity_x.dart";

class MyTaskDialog extends StatelessWidget {
  static int? index;
  const MyTaskDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final myProvider = Provider.of<TaskProvider>(context);
    return AlertDialog(
      title: Container(
        padding: EdgeInsets.fromLTRB(12.0, 10.0, 10.0, 10.0),
        constraints: BoxConstraints(minHeight: 40.0, minWidth: 85),
        decoration: BoxDecoration(
          color: context.theme.canvasColor,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Text("See Task and Do it"),
      ),
      titleTextStyle: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 25.0,
      ),
      content: SizedBox(
        height: 170,
        width: 100,
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
          decoration: BoxDecoration(
            border: Border.all(
              color: context.theme.splashColor,
              width: 3.0,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.fromLTRB(18.0, 0, 20.0, 12.0),
              child: "${myProvider.tasksList[index!]["task"]}".text.color(context.theme.hintColor).bold.justify
                  .size(20.0)
                  .make(),
            ),
          ),
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          style: ButtonStyle(
            fixedSize: WidgetStateProperty.all(Size(75, 40)),
            backgroundColor: WidgetStateProperty.all(context.theme.focusColor),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            "Cancel",
            textAlign: TextAlign.end,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

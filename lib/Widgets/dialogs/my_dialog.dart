import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";
import "package:velocity_x/velocity_x.dart";

import "package:to_do_list/backend/task_provider.dart";

class MyDialog extends StatefulWidget {
  static TextEditingController task = TextEditingController();

  static int? taskIndex;
  const MyDialog({super.key});

  @override
  State<MyDialog> createState() => _MyDialogState();
}

class _MyDialogState extends State<MyDialog> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final myProvider = Provider.of<TaskProvider>(context);
    return AlertDialog(
      title: Text("Manage Your Task"),
      titleTextStyle: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
        fontWeight: FontWeight.bold,
        color: context.theme.canvasColor,
        fontSize: 25.0,
      ),
      titlePadding: EdgeInsets.only(left: 32.0, top: 25.0),

      content: SizedBox(
        height: 80,
        width: 100,
        child: Column(
          children: [
            10.heightBox,
            Form(
              key: _formKey,
              child: TextFormField(
                autofocus: true,
                controller: MyDialog.task,
                style: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
                  color: context.theme.hintColor,
                ),
                decoration: InputDecoration(hintText: "Enter your Task"),
                validator: (value) {
                  if ((value == "" || value == null || value.isEmpty)) {
                    return "Task must be written first";
                  } else {
                    return null;
                  }
                },
              ),
            ),
          ],
        ),
      ),
      actionsAlignment: MainAxisAlignment.spaceAround,
      actions: [
        TextButton(
          style: ButtonStyle(
            fixedSize: WidgetStateProperty.all(Size(75, 40)),
            backgroundColor: WidgetStateProperty.all(context.theme.focusColor),
          ),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              if (MyDialog.taskIndex != null) {
                myProvider.updateTask(MyDialog.taskIndex!, MyDialog.task.text);
                MyDialog.taskIndex = null;
              } else {
                myProvider.addTask(MyDialog.task.text);
              }
              Navigator.pop(context);
              MyDialog.task.text = "";
            }
          },
          child: Text(
            "Save",
            textAlign: TextAlign.end,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        TextButton(
          style: ButtonStyle(
            fixedSize: WidgetStateProperty.all(Size(75, 40)),
            backgroundColor: WidgetStateProperty.all(context.theme.focusColor),
          ),
          onPressed: () {
            Navigator.pop(context);
            MyDialog.taskIndex = null;
            MyDialog.task.text = "";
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

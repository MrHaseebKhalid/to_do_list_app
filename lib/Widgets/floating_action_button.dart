import "package:flutter/material.dart";
import "package:to_do_list/Widgets/dialogs/my_dialog.dart";
import "package:velocity_x/velocity_x.dart";

class MyFloatingButton extends StatelessWidget {
  const MyFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 19.0),
      child: FloatingActionButton(
        elevation: 7.0,
        backgroundColor: context.theme.canvasColor,
        onPressed: () {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) {
              return PopScope(canPop: false, child: MyDialog());
            },
          );
        },
        child: Icon(Icons.add, color: Colors.white, size: 30.0),
      ),
    );
  }
}

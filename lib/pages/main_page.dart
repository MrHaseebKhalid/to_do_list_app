import "package:flutter/material.dart";
import "package:to_do_list/Widgets/floating_action_button.dart";
import "package:to_do_list/Widgets/main_header.dart";
import "package:to_do_list/Widgets/search_bar.dart";
import "package:to_do_list/Widgets/task_box.dart";
import "package:velocity_x/velocity_x.dart";

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      floatingActionButton: MyFloatingButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MainHeader(),
              MySearchBar(),
              30.heightBox,

              "Tasks".text.bold.color(context.theme.splashColor).xl4.make(),
              5.heightBox,
              MyTaskBox(),
            ],
          ).p16(),
        ],
      ),
    );
  }
}

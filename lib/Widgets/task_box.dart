import "dart:async";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";
import "package:to_do_list/Widgets/dialogs/my_dialog.dart";
import "package:to_do_list/Widgets/dialogs/task_dialog.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:velocity_x/velocity_x.dart";

class MyTaskBox extends StatefulWidget {
  const MyTaskBox({super.key});

  @override
  State<MyTaskBox> createState() => _MyTaskBoxState();
}

class _MyTaskBoxState extends State<MyTaskBox> {
  @override
  Widget build(BuildContext context) {
    final myProvider = Provider.of<TaskProvider>(context);

    return Container(
      padding: EdgeInsets.fromLTRB(12.0, 20.0, 12.0, 28.0),
      decoration: BoxDecoration(
        border: Border.all(color: context.theme.splashColor, width: 5.0),
        borderRadius: BorderRadius.circular(16.0),
      ),

      child: (myProvider.tasksList.isEmpty && myProvider.completeTasks.isEmpty)
          ? Center(
              child: (myProvider.isSearch == false)
                  ? "Press \"+\" icon to add Task".text.bold
                        .color(context.theme.hintColor)
                        .xl2
                        .make()
                  : "No Search Found".text.bold
                        .color(context.theme.hintColor)
                        .xl2
                        .make(),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  if (myProvider.searchData.isNotEmptyAndNotNull)
                    Text(
                      "Search Results",
                      style: TextStyle(
                        color: context.theme.focusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 30.0,
                      ),
                    ),
                  Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Incomplete :",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18.0,
                            color: context.theme.hintColor,
                          ),
                        ),
                      ),
                      130.widthBox,
                      IconButton(
                        tooltip: "Delete All",
                        alignment: Alignment.centerRight,
                        onPressed: (myProvider.tasksList.isEmpty)
                            ? null
                            : () {
                                {
                                  myProvider.tasksList.clear();
                                  myProvider.notifyToAll();
                                }
                              },
                        icon: Icon(Icons.delete_outline, size: 30.0),
                      ),
                    ],
                  ),

                  (myProvider.tasksList.isNotEmpty)
                      ? Column(
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: myProvider.tasksList.length,
                              itemBuilder: (context, index) => Align(
                                alignment: Alignment.topCenter,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(12.0),
                                  onTap: () {
                                    MyTaskDialog.index = index;
                                    Timer(Duration(milliseconds: 200), () {
                                      showDialog(
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (context) {
                                          return PopScope(
                                            canPop: false,
                                            child: MyTaskDialog(),
                                          );
                                        },
                                      );
                                    });
                                  },
                                  child: Card(
                                    color: context.theme.shadowColor,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Checkbox(
                                          side: BorderSide(
                                            color: Colors.white,
                                            width: 2.0,
                                          ),
                                          checkColor: Colors.white,
                                          activeColor: const Color.fromARGB(
                                            255,
                                            56,
                                            201,
                                            61,
                                          ),

                                          value: myProvider.convertStringtoBool(
                                            myProvider
                                                .tasksList[index]["check"],
                                          ),
                                          onChanged: (value) async {
                                            myProvider.changeBoolOfList(
                                              true,
                                              index,
                                            );
                                            await Future.delayed(
                                              Duration(seconds: 1),
                                            );
                                            myProvider.addCompleteTask(index);
                                          },
                                        ),

                                        Flexible(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 23.0,
                                            ),
                                            child: Text(
                                              "${myProvider.tasksList[index]["task"]}",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                                fontSize: 18.0,
                                              ),
                                            ),
                                          ),
                                        ),

                                        PopupMenuButton(
                                          padding: EdgeInsets.only(bottom: 1),
                                          menuPadding: EdgeInsets.all(5.0),
                                          tooltip: "More Options",
                                          iconColor: Colors.white,
                                          itemBuilder: (context) => [
                                            PopupMenuItem(
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                              height: 12.0,
                                              onTap: () {
                                                Timer(
                                                  Duration(milliseconds: 500),
                                                  () {
                                                    MyDialog
                                                        .task
                                                        .text = myProvider
                                                        .tasksList[index]["task"];
                                                    MyDialog.taskIndex = index;
                                                    showDialog(
                                                      barrierDismissible: false,
                                                      context: context,
                                                      builder: (context) {
                                                        return PopScope(
                                                          canPop: false,
                                                          child: MyDialog(),
                                                        );
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                              child: Text("Edit"),
                                            ),
                                            PopupMenuItem(
                                              textStyle: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                              height: 12.0,
                                              onTap: () {
                                                myProvider.removeTask(index);
                                              },
                                              child: Text("Delete"),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ).pSymmetric(h: 5.0),
                                  ).wh(360.0, 50).pSymmetric(v: 2.0),
                                ),
                              ),
                            ),
                            10.heightBox,
                            Divider(
                              indent: 25.0,
                              endIndent: 25.0,
                              height: 3.0,
                              color: context.theme.focusColor,
                            ),
                            10.heightBox,
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Check ",
                                    style: GoogleFonts.latoTextTheme()
                                        .bodyMedium!
                                        .copyWith(
                                          color: context.theme.hintColor,
                                        ),
                                  ),
                                  WidgetSpan(
                                    child: Icon(
                                      Icons.check_box,
                                      size: 18.0,

                                      color: const Color.fromARGB(
                                        255,
                                        49,
                                        176,
                                        53,
                                      ),
                                    ),
                                  ),
                                  TextSpan(
                                    text: " if Task has Completed",
                                    style: GoogleFonts.latoTextTheme()
                                        .bodyMedium!
                                        .copyWith(
                                          color: context.theme.hintColor,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            "No Tasks".text.xl.bold
                                .color(context.theme.focusColor)
                                .make(),
                            15.heightBox,
                            Divider(
                              indent: 25.0,
                              endIndent: 25.0,
                              height: 3.0,
                              color: context.theme.focusColor,
                            ),
                          ],
                        ),

                  if (myProvider.completeTasks.isNotEmpty)
                    Column(
                      children: [
                        25.heightBox,
                        Row(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Completed :",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.0,
                                  color: context.theme.hintColor,
                                ),
                              ),
                            ),
                            132.widthBox,
                            IconButton(
                              tooltip: "Delete All",
                              alignment: Alignment.centerRight,
                              onPressed: (myProvider.completeTasks.isEmpty)
                                  ? null
                                  : () {
                                      {
                                        myProvider.completeTasks.clear();
                                        myProvider.notifyToAll();
                                      }
                                    },
                              icon: Icon(Icons.delete_outline, size: 30.0),
                            ),
                          ],
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: myProvider.completeTasks.length,
                          itemBuilder: (context, index) => Align(
                            alignment: Alignment.topCenter,
                            child: Opacity(
                              opacity: 0.5,
                              child: Card(
                                color: context.theme.shadowColor,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Checkbox(
                                      side: BorderSide(
                                        color: Colors.white,
                                        width: 2.0,
                                      ),
                                      checkColor: Colors.white,
                                      activeColor: const Color.fromARGB(
                                        255,
                                        56,
                                        201,
                                        61,
                                      ),

                                      value: true,
                                      onChanged: (value) {},
                                    ),
                                    Flexible(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 23.0,
                                        ),
                                        child: Text(
                                          "${myProvider.completeTasks[index]["task"]}",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                            fontSize: 18.0,
                                          ),
                                        ),
                                      ),
                                    ),

                                    PopupMenuButton(
                                      padding: EdgeInsets.only(bottom: 1),
                                      menuPadding: EdgeInsets.all(5.0),
                                      tooltip: "More Options",
                                      iconColor: Colors.white,
                                      itemBuilder: (context) => [
                                        PopupMenuItem(
                                          textStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                          height: 12.0,
                                          onTap: () {
                                            myProvider.removeCompleteTask(
                                              index,
                                            );
                                          },
                                          child: Text("Delete"),
                                        ),
                                      ],
                                    ),
                                  ],
                                ).pSymmetric(h: 5.0),
                              ).wh(360.0, 50).pSymmetric(v: 2.0),
                            ),
                          ),
                        ),
                        10.heightBox,
                        Divider(
                          indent: 25.0,
                          endIndent: 25.0,
                          height: 3.0,
                          color: context.theme.focusColor,
                        ),
                        10.heightBox,
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Press",
                                style: GoogleFonts.latoTextTheme().bodyMedium!
                                    .copyWith(color: context.theme.hintColor),
                              ),
                              WidgetSpan(
                                child: Icon(
                                  Icons.more_vert,
                                  size: 15.0,
                                  color: context.theme.hintColor,
                                ),
                              ),
                              TextSpan(
                                text: "to delete Completed Task",
                                style: GoogleFonts.latoTextTheme().bodyMedium!
                                    .copyWith(color: context.theme.hintColor),
                              ),
                            ],
                          ),
                        ),
                        10.heightBox,
                      ],
                    ),
                ],
              ),
            ),
    ).wh(315, 420);
  }
}

import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";
import "package:to_do_list/backend/task_provider.dart";
import "package:velocity_x/velocity_x.dart";

class MySearchBar extends StatefulWidget {
  static TextEditingController mySearch = TextEditingController();
  const MySearchBar({super.key});

  @override
  State<MySearchBar> createState() => _MySearchBarState();
}

class _MySearchBarState extends State<MySearchBar> {
  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<TaskProvider>(context);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.theme.hoverColor, width: 3.0),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextFormField(
            autofocus: false,
            keyboardType: TextInputType.text,
            onTapOutside: (event) {
              MySearchBar.mySearch.text = "";
              myProvider.searchData = "";
              FocusScope.of(context).unfocus();
              myProvider.changeSearchBool(false);
            },
            onTap: () {
              myProvider.changeSearchBool(true);
            },
            onChanged: (value) {
              myProvider.searchData = value;
              if (myProvider.searchData != "") {
                myProvider.addToSearchTasksList(value);
                myProvider.addToSearchCompleteList(value);
              } else {
                myProvider.notifyToAll();
              }
            },
            controller: MySearchBar.mySearch,
            style: GoogleFonts.latoTextTheme().bodyMedium!.copyWith(
              color: context.theme.hintColor,
            ),
            decoration: InputDecoration(
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              hintText: "Search your's work here",
            ),
          ).wh(200, 40).pOnly(left: 15.0, bottom: 5.0),

          (myProvider.isSearch == true)
              ? IconButton(
                  tooltip: "Cancel",
                  alignment: Alignment(1, -2),
                  onPressed: () {
                    MySearchBar.mySearch.text = "";
                    myProvider.searchData = "";
                    FocusScope.of(context).unfocus();
                    myProvider.changeSearchBool(false);
                  },
                  icon: Icon(Icons.cancel_outlined, size: 23.0),
                ).wh(40, 40).pOnly(right: 10.0)
              : IconButton(
                  tooltip: "Search",
                  alignment: Alignment(1, -1),
                  onPressed: () {},
                  icon: Icon(Icons.search_outlined, size: 23.0),
                ).wh(40, 40).pOnly(right: 10.0),
        ],
      ),
    ).wh(310, 45).pOnly(left: 5.0);
  }
}

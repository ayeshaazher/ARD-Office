import 'package:ard_office/model/filesData.dart';
import 'package:ard_office/widget/menubottomsheet.dart';
import 'package:flutter/material.dart';
import '../screen_base.dart';

class Trailing_Data extends StatefulWidget {
  Trailing_Data({required this.fileobj});

  final fileobj;

  @override
  State<Trailing_Data> createState() => _Trailing_DataState();
}

class _Trailing_DataState extends State<Trailing_Data> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () {
            late int originalindex;
            final obj = FileData().filesData;
            for (int i = 0; i < obj.length; i++) {
              if (obj[i].name == widget.fileobj.name &&
                  obj[i].time == widget.fileobj.time) {
                originalindex = i;
              }
            }
            if (fav[originalindex] == 'false') {
              fav[originalindex] = 'true';
            } else if (fav[originalindex] == 'true') {
              fav[originalindex] = 'false';
            }
            setState(() {
              if (Screenbase.selectedIndex == 1) {
                Screenbase.selectedIndex = 1;
              } else if (Screenbase.selectedIndex == 2) {
                Screenbase.selectedIndex = 2;
              } else if (Screenbase.selectedIndex == 3) {
                Screenbase.selectedIndex = 3;
              }
            });
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Screenbase(),
              ),
            );
          },
          icon: widget.fileobj.isFav
              ? Icon(
                  Icons.favorite,
                  color: Color(0XFFC72423),
                )
              : Icon(
                  Icons.favorite_outline_rounded,
                  color: Color(0XFF6D6D6D),
                ),
        ),
        IconButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) => SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: menuBottomSheet(
                    fileobj: widget.fileobj,
                  ),
                ),
              ),
            );
          },
          icon: Icon(Icons.more_vert_sharp),
        ),
      ],
    );
  }
}

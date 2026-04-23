import 'package:flutter/material.dart';
import 'package:ard_office/model/filesData.dart';
import '../screen_base.dart';
import 'dart:io';

class DelCustomDialog extends StatefulWidget {
  DelCustomDialog({required this.fileobj});
  final fileobj;

  @override
  State<DelCustomDialog> createState() => _DelCustomDialogState();
}

class _DelCustomDialogState extends State<DelCustomDialog> {
  @override
  bool? check = false;

  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.only(
        top: 50.0,
        bottom: 50.0,
        left: 0.0,
        right: 0.0,
      ),
      title: Text("Clear records"),
      content: Container(
        width: 290,
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Flexible(
              child: Text(
                widget.fileobj.name,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15.0,
                  color: Color(0XFF6D6D6D),
                ),
              ),
            ),
            SizedBox(
              height: 10.0,
            ),
            CheckboxMenuButton(
              child: Text(
                "Delete the local one(s) in your device",
                style: TextStyle(
                  fontSize: 14.0,
                  color: Color(0XFF6D6D6D),
                ),
              ),
              value: check,
              onChanged: (newValue) {
                setState(() {
                  check = newValue;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                late int originalindex;
                final obj = FileData().filesData;
                for (int i = 0; i < obj.length; i++) {
                  if (obj[i].name == widget.fileobj.name &&
                      obj[i].time == widget.fileobj.time &&
                      obj[i].type == widget.fileobj.type) {
                    originalindex = i;
                  }
                }
                if (check == true) {
                  deleteFile(File(widget.fileobj.path));
                }
                FileData().deleteTask(widget.fileobj);
                files.removeAt(originalindex);
                time.removeAt(originalindex);
                fav.removeAt(originalindex);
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
              child: Text("Erase"),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> deleteFile(File filedel) async {
    try {
      if (await filedel.exists()) {
        await filedel.delete();
      }
    } catch (e) {
      AlertDialog(
        title: Text('Alert'),
        content: Text(
          "Error in getting access to the file",
          style: TextStyle(
            fontSize: 14.0,
            color: Color(0XFF6D6D6D),
          ),
        ),
      );
    }
  }
}

import 'package:flutter/material.dart';
import 'package:ard_office/model/filesData.dart';
import '../screen_base.dart';
import 'dart:io';

class RenameCustomDialog extends StatefulWidget {
  RenameCustomDialog({required this.fileobj});
  final fileobj;

  @override
  State<RenameCustomDialog> createState() => _RenameCustomDialogState();
}

class _RenameCustomDialogState extends State<RenameCustomDialog> {
  @override
  String newPath = "";

  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.only(
        top: 50.0,
        bottom: 50.0,
        left: 0.0,
        right: 0.0,
      ),
      title: Text("Rename"),
      content: Container(
        width: 290,
        height: 100,
        child: TextFormField(
          initialValue: widget.fileobj.name,
          keyboardType: TextInputType.name,
          autofocus: true,
          textAlign: TextAlign.center,
          onChanged: (value) {
            newPath = value;
          },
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
                if (newPath != "") {
                  late int originalindex;
                  String type = widget.fileobj.type;
                  final obj = FileData().filesData;
                  for (int i = 0; i < obj.length; i++) {
                    if (obj[i].name == widget.fileobj.name &&
                        obj[i].time == widget.fileobj.time &&
                        obj[i].type == widget.fileobj.type) {
                      originalindex = i;
                    }
                  }
                  renameFile(File(widget.fileobj.path), newPath);
                  var path = File(widget.fileobj.path).path;
                  var lastSeparator = path.lastIndexOf(Platform.pathSeparator);
                  var newFilePath =
                      path.substring(0, lastSeparator + 1) + newPath;
                  files.insert(originalindex, '$newFilePath.$type');
                  files.removeAt(originalindex + 1);
                  FileData().addTask();
                }
                setState(() {
                  FileData().addTask();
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
              child: Text("OK"),
            ),
          ],
        ),
      ],
    );
  }

  Future<File> renameFile(File file, String newFilePath) async {
    if (await file.exists() == false) {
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
    var path = file.path;
    var lastSeparator = path.lastIndexOf(Platform.pathSeparator);
    var newPath = path.substring(0, lastSeparator + 1) + newFilePath;
    String type = widget.fileobj.type;
    return file.rename('$newPath.$type');
  }
}

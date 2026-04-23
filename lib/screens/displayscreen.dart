import 'package:ard_office/FileView.dart';
import 'package:ard_office/widget/trailing_data.dart';
import 'package:flutter/material.dart';
import 'package:ard_office/model/filesData.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ard_office/permission_util.dart';

class DisplayScreen extends StatefulWidget {
  DisplayScreen({
    required this.image,
    required this.filelist,
    required this.listcount,
    required this.text,
  });
  final String image;
  final filelist;
  final int listcount;
  final String text;

  @override
  State<DisplayScreen> createState() => _DisplayScreenState();
}

class _DisplayScreenState extends State<DisplayScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Image(
            image: AssetImage(
              widget.image,
            ),
            width: 200.0,
            height: 200.0,
          ),
        ),
        if (widget.listcount == 0) Center(child: Text(widget.text)),
        Flexible(
          child: ListView.builder(
            itemBuilder: (context, index) {
              final fileObj = widget.filelist[index];
              String filePath = fileObj.path;
              final fileName = fileObj.name;
              final fileType = fileObj.type;
              final fileTime = fileObj.time;
              final fileLocation = fileObj.location;
              late String image;
              if (fileType == 'pdf') {
                image = 'images/pdficon.png';
              } else if (fileType == 'doc' || fileType == 'docx') {
                image = 'images/docicon.png';
              } else if (fileType == 'xls' || fileType == 'xlsx') {
                image = 'images/xlsicon.png';
              } else if (fileType == 'ppt' || fileType == 'pptx') {
                image = 'images/ppticon.png';
              } else if (fileType == 'txt') {
                image = 'images/txticon.png';
              } else {
                image = "";
              }
              return ListTile(
                leading: Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: Image(image: AssetImage('$image')),
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(fileName),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          fileLocation,
                          style: TextStyle(fontSize: 12),
                        ),
                        Flexible(
                          child: Text(
                            timeago.format(DateTime.parse(fileTime)),
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                trailing: Trailing_Data(
                  fileobj: fileObj,
                ),
                onTap: () {
                  setState(() {});
                  late int originalindex;
                  final obj = FileData().filesData;
                  for (int i = 0; i < obj.length; i++) {
                    if (obj[i].name == fileObj.name &&
                        obj[i].time == fileObj.time) {
                      originalindex = i;
                    }
                  }
                  onTap(context, filePath, filePath, originalindex);
                },
              );
            },
            itemCount: widget.listcount,
          ),
        ),
      ],
    );
  }

  Future onTap(BuildContext context, String downloadUrl, String downloadPath,
      int index) async {
    int lenght = time.length;
    if (lenght > index && time.isNotEmpty) {
      if (time[index].isNotEmpty) {
        time.insert(
            index, DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()));
        time.removeAt(index + 1);
      }
    } else {
      time.add(DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()));
    }
    bool isGranted = await PermissionUtil.check();
    if (isGranted) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (ctx) {
          return Viewer(
            path: downloadPath,
          );
        }),
      );
    } else {
      debugPrint('no permission');
    }
  }
}

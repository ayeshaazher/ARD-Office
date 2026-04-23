import 'package:flutter/material.dart';
import 'package:ard_office/widget/delcustimdialog.dart';
import 'package:ard_office/widget/renamecustomdialog.dart';
import 'package:share_extend/share_extend.dart';

class menuBottomSheet extends StatefulWidget {
  menuBottomSheet({required this.fileobj});
  final fileobj;

  @override
  State<menuBottomSheet> createState() => _menuBottomSheetState();
}

class _menuBottomSheetState extends State<menuBottomSheet> {
  @override
  Widget build(BuildContext context) {
    late String image;
    String fileType = widget.fileobj.type;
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
    return Container(
      color: Color(0xff757575),
      child: Container(
        padding: EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image(image: AssetImage('$image')),
                Flexible(
                  child: Text(
                    widget.fileobj.name,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            ListTile(
              leading: Icon(
                Icons.drive_file_rename_outline_sharp,
                color: Color(0XFF6D6D6D),
              ),
              title: Text(
                'Rename',
                style: TextStyle(
                  color: Color(0XFF6D6D6D),
                ),
              ),
              onTap: () {
                OnRename();
              },
            ),
            ListTile(
              leading: Icon(
                Icons.delete_sharp,
                color: Color(0XFF6D6D6D),
              ),
              title: Text(
                'Delete',
                style: TextStyle(
                  color: Color(0XFF6D6D6D),
                ),
              ),
              onTap: () {
                OnDelete();
              },
            ),
            ListTile(
              leading: Icon(
                Icons.share,
                color: Color(0XFF6D6D6D),
              ),
              title: Text(
                'Share',
                style: TextStyle(
                  color: Color(0XFF6D6D6D),
                ),
              ),
              onTap: () {
                OnShare();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<dynamic> OnRename() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return RenameCustomDialog(
          fileobj: widget.fileobj,
        );
      },
    );
  }

  Future<dynamic> OnShare() async {
    ShareExtend.share(widget.fileobj.path, "file");
  }

  Future<dynamic> OnDelete() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return DelCustomDialog(
          fileobj: widget.fileobj,
        );
      },
    );
  }
}

import 'package:ard_office/FileView.dart';
import 'package:ard_office/model/filesData.dart';
import 'package:ard_office/permission_util.dart';
import 'package:flutter/material.dart';
import 'package:ard_office/model/files.dart';
import 'package:intl/intl.dart';

class searchPage extends StatefulWidget {
  const searchPage({Key? key}) : super(key: key);

  @override
  State<searchPage> createState() => _searchPageState();
}

class _searchPageState extends State<searchPage> {
  bool isActive = false;
  var _controller = TextEditingController();
  List<FileDoc> list = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            setState(() {});
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: Color(0XFF6D6D6D),
          ),
        ),
        title: TextField(
          controller: _controller,
          onChanged: (value) {
            //Do something with the user input.
            setState(() {
              if (value != '') {
                isActive = true;
              } else {
                isActive = false;
              }
            });
            search(value);
          },
          autofocus: true,
          textAlign: TextAlign.left,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: "Search files",
            suffix: isActive
                ? IconButton(
                    onPressed: () {
                      _controller.clear();
                    },
                    icon: Icon(
                      Icons.cancel,
                      color: Color(0XFF6D6D6D),
                    ),
                  )
                : null,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 10.0,
          ),
          if (list.length == 0) Center(child: Text('No item found')),
          Expanded(
            child: ListView.builder(
              itemBuilder: (contex, index) {
                final files = list[index];
                String filePath = files.path;
                final fileType = files.type;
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
                }
                return ListTile(
                  leading: Image(image: AssetImage('$image')),
                  title: Text(
                    files.name,
                  ),
                  onTap: () {
                    setState(() {});
                    onTap(context, filePath, filePath, index);
                  },
                );
              },
              itemCount: list.length,
            ),
          ),
        ],
      ),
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

  void search(String search) {
    List<FileDoc>? result = FileData()
        .filesData
        .where((file) {
          final filesname = file.name.toLowerCase();
          final input = search.toLowerCase();
          return filesname.contains(input);
        })
        .cast<FileDoc>()
        .toList();
    setState(() {
      list = result;
    });
  }
}

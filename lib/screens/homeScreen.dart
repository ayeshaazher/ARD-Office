import 'dart:io';
import 'package:ard_office/FileView.dart';
import 'package:filesystem_picker/filesystem_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/filesData.dart';
import '../permission_util.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 20.0,
        ),
        Image(
          image: AssetImage(
            'images/home.png',
          ),
          width: 180.0,
          height: 180.0,
        ),
        SizedBox(
          height: 10.0,
        ),
        Expanded(
          child: ListView(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      TextButton(
                        onPressed: () {
                          List<String> extension = ['.pdf'];
                          setState(() {
                            pickfile(extension, context);
                          });
                        },
                        child: Image.asset('images/pdf.png'),
                        style: ButtonStyle(
                          fixedSize:
                              MaterialStatePropertyAll(Size.fromWidth(150.0)),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          List<String> extension = ['.xls', '.xlsx'];
                          setState(() {
                            pickfile(extension, context);
                          });
                        },
                        child: Image.asset('images/xls.png'),
                        style: ButtonStyle(
                          fixedSize:
                              MaterialStatePropertyAll(Size.fromWidth(150.0)),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          List<String> extension = ['.txt'];
                          setState(() {
                            pickfile(extension, context);
                          });
                        },
                        child: Image.asset('images/txt.png'),
                        style: ButtonStyle(
                          fixedSize:
                              MaterialStatePropertyAll(Size.fromWidth(150.0)),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 20.0,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextButton(
                        onPressed: () {
                          List<String> extension = ['.doc', '.docx'];
                          setState(() {
                            pickfile(extension, context);
                          });
                        },
                        child: Image.asset('images/doc.png'),
                        style: ButtonStyle(
                          fixedSize:
                              MaterialStatePropertyAll(Size.fromWidth(150.0)),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          List<String> extension = ['.ppt', '.pptx'];
                          setState(() {
                            pickfile(extension, context);
                          });
                        },
                        child: Image.asset('images/ppt.png'),
                        style: ButtonStyle(
                          fixedSize:
                              MaterialStatePropertyAll(Size.fromWidth(150.0)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  void pickfile(List<String> givenExtension, BuildContext context) async {
    bool isGranted = await PermissionUtil.check();
    if (isGranted == true) {
      final Directory? rootPath = await Directory('storage/emulated/0');
      String? path = await FilesystemPicker.open(
          title: 'Open file',
          context: context,
          rootDirectory: rootPath!,
          theme: FilesystemPickerTheme(
            topBar: FilesystemPickerTopBarThemeData(
              backgroundColor: Color(0XFF1C6A7C),
              titleTextStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            fileList: FilesystemPickerFileListThemeData(
              folderIcon: Icons.folder_outlined,
              fileIconColor: Color(0XFF1C6A7C),
              folderIconColor: Color(0XFF1C6A7C),
            ),
          ),
          fsType: FilesystemType.file,
          allowedExtensions: givenExtension,
          fileTileSelectMode: FileTileSelectMode.wholeTile);
      if (path != null) {
        files.add(path);
        fav.add('false');
        setState(() {});
        onTap(context, path, path, files.length - 1);
      }
    } else {
      _dialogBuilder(context);
    }
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Alert'),
          content: Text('No Access is Granted'),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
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

import 'package:ard_office/permission_util.dart';
import 'package:ard_office/screens/displayscreen.dart';
import 'package:flutter/material.dart';
import 'package:ard_office/screens/homeScreen.dart';
import 'package:ard_office/screens/search.dart';
import 'package:ard_office/model/filesData.dart';
import 'package:filesystem_picker/filesystem_picker.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'FileView.dart';
import 'package:url_launcher/url_launcher.dart';

class Screenbase extends StatefulWidget {
  static int selectedIndex = 0;

  static late AppBar appBar;
  @override
  State<Screenbase> createState() => _ScreenbaseState();
}

class _ScreenbaseState extends State<Screenbase> {
  void _onItemTapped(int index) {
    setState(() {
      Screenbase.selectedIndex = index;
    });
  }

  selectedScreen() {
    if (Screenbase.selectedIndex == 0) {
      return HomeScreen();
    } else if (Screenbase.selectedIndex == 1) {
      return DisplayScreen(
        image: 'images/recent.png',
        filelist: FileData().filesrecent,
        listcount: FileData().getrecentlength,
        text: 'No files opened',
      );
    } else if (Screenbase.selectedIndex == 2) {
      return DisplayScreen(
        image: 'images/favorites.png',
        filelist: FileData().filesfav,
        listcount: FileData().getfavlength,
        text: 'No favorites files',
      );
    } else if (Screenbase.selectedIndex == 3) {
      return DisplayScreen(
        image: 'images/allfiles.png',
        filelist: FileData().allfiles,
        listcount: FileData().getallfileslength,
        text: 'No files opened',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    AppBar defaultAppBar = AppBar(
      leading: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Image(
          image: AssetImage("images/appbar.png"),
          width: 100.0,
          height: 120.0,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => searchPage()));
          },
          icon: Icon(
            Icons.search,
            color: Color(0XFF6D6D6D),
          ),
        )
      ],
    );
    Screenbase.appBar = defaultAppBar;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            List<String> extention = [
              '.pdf',
              '.doc',
              '.docx',
              '.xls',
              '.xlsx',
              '.ppt',
              '.pptx',
              '.txt',
            ];
            pickfile(context, extention);
          });
        },
        backgroundColor: Color(0XFF1C6A7C),
        child: Icon(Icons.add),
      ),
      appBar: Screenbase.appBar,
      body: selectedScreen(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.grey,
              blurRadius: 5,
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.av_timer),
              label: 'Recent',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_outline_rounded),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.folder_open_rounded),
              label: 'All Files',
            ),
          ],
          currentIndex: Screenbase.selectedIndex,
          unselectedLabelStyle: TextStyle(
            color: Color(0XFF6D6D6D),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          selectedLabelStyle: TextStyle(
            color: Color(0XFF6D6D6D),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          showUnselectedLabels: true,
          showSelectedLabels: true,
          unselectedItemColor: Color(0XFF6D6D6D),
          selectedItemColor: Color(0XFF112695),
          onTap: _onItemTapped,
        ),
      ),
    );
  }

  void pickfile(BuildContext context, List<String> givenExtension) async {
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
          allowedExtensions: givenExtension,
          fsType: FilesystemType.file,
          fileTileSelectMode: FileTileSelectMode.wholeTile);
      if (path != null) {
        files.add(path);
        fav.add('false');
        setState(() {});
        onTap(context, path, files.length - 1);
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

  Future onTap(BuildContext context, String downloadPath, int index) async {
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
      
      // Navigator.of(context).push(
      //   MaterialPageRoute(builder: (ctx) {
      //     return Viewer(
      //       path: downloadPath,
      //     );
      //   }),
      // );
    } else {
      debugPrint('no permission');
    }
  }
}

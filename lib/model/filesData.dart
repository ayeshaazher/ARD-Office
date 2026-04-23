import 'package:flutter/foundation.dart';
import 'package:ard_office/model/files.dart';
import 'dart:collection';

late List<String> files;
late List<String> time;
late List<String> fav;

class FileData extends ChangeNotifier {
  List<FileDoc> _files = [];
  FileData() {
    addTask();
  }
  UnmodifiableListView get filesData {
    return UnmodifiableListView(_files);
  }

  UnmodifiableListView get filesfav {
    return UnmodifiableListView(_files.where((i) => i.isFav).toList());
  }

  UnmodifiableListView get filesrecent {
    _files.sort((a, b) {
      var adate = a.time;
      var bdate = b.time;
      return -adate.compareTo(bdate);
    });
    return UnmodifiableListView(_files);
  }

  UnmodifiableListView get allfiles {
    return UnmodifiableListView(_files.reversed);
  }

  int get fileCount {
    return _files.length;
  }

  int get getfavlength {
    return ((_files.where((i) => i.isFav).toList()).length);
  }

  int get getrecentlength {
    _files.sort((a, b) {
      var adate = a.time;
      var bdate = b.time;
      return -adate.compareTo(bdate);
    });
    return (_files.length);
  }

  int get getallfileslength {
    return (_files.reversed.length);
  }

  static String getFileName(String filePath) {
    if (filePath.isEmpty) {
      return '';
    }

    final int i = filePath.lastIndexOf('/');
    return i <= -1 ? '' : filePath.substring(i + 1);
  }

  /// Type of the file
  static String getFileType(String filePath) {
    if (filePath.isEmpty) {
      return '';
    }

    final int i = filePath.lastIndexOf('.');
    return i <= -1 ? '' : filePath.substring(i + 1);
  }

  void addTask() {
    for (int i = 0; i < files.length; i++) {
      var pos = files[i].lastIndexOf('.');
      var path = (pos != -1) ? files[i].substring(0, pos) : files[i];
      final name = getFileName(path);
      final type = getFileType(files[i]);
      pos = files[i].lastIndexOf('/');
      path = (pos != -1) ? files[i].substring(0, pos) : files[i];
      final location = getFileName(path);
      bool? favData = null;
      if (fav[i] == 'true') {
        favData = true;
      } else if (fav[i] == 'false') {
        favData = false;
      }
      _files.add(
        FileDoc(
          name: name,
          type: type,
          location: location,
          time: time[i],
          path: files[i],
          isFav: favData!,
        ),
      );
    }
    notifyListeners();
  }

  void makeFAV(FileDoc file) {
    file.toggleDone();
    notifyListeners();
  }

  void deleteTask(FileDoc file) {
    _files.remove(file);
  }
}

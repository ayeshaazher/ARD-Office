import 'dart:io';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:flutter/material.dart';

class Viewer extends StatefulWidget {
  Viewer({required this.path});
  final String path;

  @override
  _ViewerState createState() => _ViewerState();
}

class _ViewerState extends State<Viewer> {
  late String name;
  Widget build(BuildContext context) {
    name = getFileName(widget.path);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(name),
      ),
      body: SfPdfViewer.file(File(widget.path)),
    );
  }

  static String getFileName(String filePath) {
    if (filePath.isEmpty) {
      return '';
    }
    var pos = filePath.lastIndexOf('.');
    var path = (pos != -1) ? filePath.substring(0, pos) : filePath;
    final int i = path.lastIndexOf('/');
    return i <= -1 ? '' : path.substring(i + 1);
  }
}

class FileDoc {
  late final String name;
  final String type;
  final String location;
  final String time;
  final String path;
  bool isFav;
  FileDoc({
    required this.name,
    required this.type,
    required this.location,
    required this.time,
    required this.path,
    required this.isFav,
  });

  void toggleDone() {
    isFav = !isFav;
  }
}

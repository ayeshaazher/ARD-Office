import 'package:ard_office/screen_base.dart';
import 'package:flutter/material.dart';
import 'package:ard_office/model/filesData.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(MyApp());
  //flutter pub run flutter_native_splash:create
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
    initialization();
    files = time = fav = [];
    setState(() {
      read();
    });
  }

  void initialization() async {
    await Future.delayed(const Duration(seconds: 5));
    FlutterNativeSplash.remove();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.paused:
        setState(() {
          read();
        });
        break;
      case AppLifecycleState.resumed:
        setState(() {
          read();
        });
        break;
      case AppLifecycleState.inactive:
        start();
        break;
      case AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Color(0xffFFFFFF),
        appBarTheme: AppBarTheme(
          color: Colors.white,
        ),
        //appBarTheme:,
      ),
      home: Screenbase(),
    );
  }

  start() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'my_files';
    prefs.setStringList(key, files);
    final value = prefs.getStringList('my_files');
    files = [];
    final key1 = 'my_time';
    prefs.setStringList(key1, time);
    final valuet = prefs.getStringList('my_time');
    time = [];
    final key2 = 'my_fav';
    prefs.setStringList(key2, fav);
    final valuef = prefs.getStringList('my_fav');
    fav = [];
  }

  read() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? value = prefs.getStringList('my_files') ?? files;
    files = value;
    List<String>? value1 = prefs.getStringList('my_time') ?? time;
    time = value1;
    List<String>? value2 = prefs.getStringList('my_fav') ?? fav;
    fav = value2;
  }
}

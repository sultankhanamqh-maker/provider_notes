import 'package:flutter/cupertino.dart';
import 'package:notes_app/Ui/add_notes_page.dart';
import 'package:notes_app/Ui/home_page.dart';
import 'package:notes_app/Ui/splash_screen.dart';

class AppRoutes {

  static const String home_page = "/";
  static const String splash_page = "/splesh_page";
  static const String add_notes_page = "/add_notes_page";


  static Map<String , WidgetBuilder> routes = {
    home_page : (_)  => HomePage(),
    splash_page : (_) => SplashPage(),
    add_notes_page : (_) => AddNotesPage()

  };




}
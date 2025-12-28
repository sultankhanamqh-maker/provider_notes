import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/app_routes.dart';
import 'package:notes_app/Ui/splash_screen.dart';
import 'package:notes_app/data/local/db_helper.dart';
import 'package:notes_app/provider/notes_provider.dart';
import 'package:provider/provider.dart';

import 'Ui/home_page.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => NotesProvider(dbHelper: DbHelper.getInstance()), child: MyApp(),),);

}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: AppRoutes.routes,
      initialRoute: AppRoutes.splash_page,

    );
  }
}
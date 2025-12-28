import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/app_routes.dart';

class SplashPage extends StatefulWidget{

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2),(){
      Navigator.pushReplacementNamed(context, AppRoutes.home_page);
    });
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xff252525),
     body: SafeArea(child: Column(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Center(child: Image.asset("assets/images/notes_logo-removebg-preview.png",color: Colors.white,)),
         Text("Notes",style: TextStyle(fontSize: 30,color: Colors.white),)
       ],
     )),

    );

  }
}

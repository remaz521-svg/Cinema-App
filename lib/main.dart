import 'package:flutter/material.dart';
import 'package:moive_app/screens/home_screen.dart';
import 'package:moive_app/screens/login_screen.dart';
import 'package:moive_app/screens/main_screen.dart';
import 'package:moive_app/screens/signup_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "IBM_Plex_Sans_Arabic"),
      routes: {
        "SignupScreen": (context) => SignupScreen(),
        "LoginScreen": (context) => LoginScreen(),
      },
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: MainScreen(),
      ),
    );
  }
}

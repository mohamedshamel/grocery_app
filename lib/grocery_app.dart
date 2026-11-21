import 'package:flutter/material.dart';
import 'package:grothy_app/home_screen.dart';
import 'package:grothy_app/signup_screen.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SignupScreen());
  }
}

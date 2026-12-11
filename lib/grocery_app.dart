import 'package:flutter/material.dart';
import 'package:grothy_app/bottom_nav_bar.dart';
import 'package:grothy_app/conterscreen.dart';
import 'package:grothy_app/search_screen.dart';
import 'package:grothy_app/splash_screen.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SearchScreen());
  }
}

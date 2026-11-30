import 'package:flutter/material.dart';
import 'package:grothy_app/bottom_nav_bar.dart';

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: BottomNavBar());
  }
}

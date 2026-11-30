import 'package:flutter/material.dart';
import 'package:grothy_app/account_screen.dart';
import 'package:grothy_app/cart_screen.dart';
import 'package:grothy_app/explore_screen.dart';
import 'package:grothy_app/favorurite_screen.dart';
import 'package:grothy_app/home_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int current = 0;
  List<Widget> screens = [
    HomeScreen(),
    Explorecreen(),
    CartScreen(),
    FavoruriteScreen(),
    AccountScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[current],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            current = index;
          });
        },
        selectedItemColor: Color(0xff53B175),
        unselectedItemColor: Color(0xff181725),
        currentIndex: current,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Shop"),
          BottomNavigationBarItem(
            icon: Icon(Icons.manage_search_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: "Favourite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "Account",
          ),
        ],
      ),
    );
  }
}

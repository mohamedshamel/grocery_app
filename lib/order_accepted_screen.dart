import 'package:flutter/material.dart';
import 'package:grothy_app/bottom_nav_bar.dart';
import 'package:grothy_app/widgets/button_action.dart';

class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 65),

                Image.asset("assets/TrueIcon.png"),
                Text(
                  "Your Order has been\naccepted",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 28),
                ),
                SizedBox(height: 5),
                Text(
                  "Your items has been placcd and is on \n\tit’s way to being processed",
                  style: TextStyle(fontSize: 16, color: Color(0xff7C7C7C)),
                ),
                SizedBox(height: 130),
                ButtonAction(
                  color: Color(0xff53B175),
                  text: "Track Order",
                  margin: 2,
                  textcolor: Colors.white,
                ),
                SizedBox(height: 2),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return BottomNavBar();
                        },
                      ),
                    );
                  },
                  child: ButtonAction(
                    color: Colors.white,
                    text: "Back to Home",
                    margin: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

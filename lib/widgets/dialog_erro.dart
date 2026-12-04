import 'package:flutter/material.dart';
import 'package:grothy_app/bottom_nav_bar.dart';
import 'package:grothy_app/widgets/button_action.dart';

class DialogErro extends StatelessWidget {
  const DialogErro({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close, size: 25),
                  ),
                ),

                Image.asset("assets/faveicon.png"),

                Text(
                  "Oops! Order Failed",
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Something went tembly wrong.",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Color(0xff7C7C7C),
                  ),
                ),
                SizedBox(height: 60),
                ButtonAction(
                  color: Color(0xff53B175),
                  text: "Please Try Again",
                  margin: 2,
                  textcolor: Colors.white,
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BottomNavBar()),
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

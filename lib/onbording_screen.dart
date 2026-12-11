import 'package:flutter/material.dart';
import 'package:grothy_app/login_screen.dart';
import 'package:grothy_app/signup_screen.dart';
import 'package:grothy_app/widgets/button_action.dart';

class OnbordingScreen extends StatelessWidget {
  const OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 18.5),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Image.asset("assets/onbording .png").image,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 400),
              Image.asset("assets/gazar.png"),
              Text(
                "Welcome\nto our store",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                "Ger your groceries in as fast as one hour",
                style: TextStyle(fontSize: 16, color: Color(0xffFCFCFCB2)),
              ),
              SizedBox(height: 10),
              InkWell(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: ButtonAction(
                  color: Color(0xff53B175),
                  text: "Get Started",
                  margin: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

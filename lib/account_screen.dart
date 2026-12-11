import 'package:flutter/material.dart';
import 'package:grothy_app/login_screen.dart';
import 'package:grothy_app/widgets/account_info.dart';
import 'package:grothy_app/widgets/account_personinfo.dart';
import 'package:grothy_app/widgets/button_action.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20.99),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: AccountPersonInfo(
                  image: 'assets/Afsar Hossen.png',
                  name: 'Afsar Hossen',
                  mail: 'Imshuvo97@gmail.com',
                  iconData: Icons.edit_outlined,
                ),
              ),
              SizedBox(height: 30),
              Divider(),

              Accountinfo(
                iconname: Icons.shopping_bag_outlined,
                dataname: 'Orders',
              ),

              Divider(),
              Accountinfo(
                iconname: Icons.contact_mail_outlined,
                dataname: "My Details",
              ),
              Divider(),
              Accountinfo(
                iconname: Icons.location_on_outlined,
                dataname: "Delivery Address",
              ),
              Divider(),
              Accountinfo(
                iconname: Icons.payment_outlined,
                dataname: "Payment Methods",
              ),
              Divider(),
              Accountinfo(
                iconname: Icons.confirmation_number_outlined,
                dataname: "Promo Cord",
              ),
              Divider(),

              Accountinfo(
                iconname: Icons.notifications_outlined,
                dataname: "Notifecations ",
              ),
              Divider(),
              Accountinfo(iconname: Icons.help_outline_sharp, dataname: "Help"),

              Divider(),
              Accountinfo(iconname: Icons.error_outline, dataname: "About "),
              Divider(),
              SizedBox(height: 52.3),
              InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                    (Route) => false,
                  );
                },
                child: ButtonAction(
                  margin: 25,
                  color: Color(0xffF2F3F2),
                  text: 'Log out',
                  textcolor: Color(0xff53B175),
                  iconData: Icons.logout,
                  coloricon: Color(0xff53B175),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

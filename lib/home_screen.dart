import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:grothy_app/widgets/card_scroll.dart';
import 'package:grothy_app/widgets/departments.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.71),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back),
                ),
                SizedBox(height: 30.31),
                Center(child: Image.asset("assets/Group.png")),

                SizedBox(height: 21.3),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, color: Color(0xffC4C4C4)),
                    Text(
                      "Dhaka, Banassre",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Color(0xff4C4F4D),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),
                TextFormField(
                  decoration: InputDecoration(
                    fillColor: Color(0xffF2F3F2),
                    filled: true,

                    prefixIcon: Icon(Icons.search, color: Colors.black),
                    hintText: "Search Store",
                    hintStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xff7C7C7C),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Department(
                  textdepart: 'Exclusive Offer',
                  textseeall: 'See all',
                ),

                SizedBox(height: 20),
                CardScroll(
                  widthbox: 173.3249969482422,
                  color: Colors.white,
                  photos: [
                    "assets/bananas.png",
                    "assets/apple.png",
                    "assets/Peach.png",
                  ],
                  nameproduct: ["Organic Bananas", "Red Apple", "Fresh Peach"],
                  amountproduct: [
                    "7pcs, Priceg",
                    "1pcs, Priceg",
                    "3pcs, Priceg",
                  ],
                  countitem: 3,
                ),
                SizedBox(height: 30),
                Department(textdepart: "Best Selling", textseeall: "See all"),
                SizedBox(height: 20.21),
                CardScroll(
                  widthbox: 173.32,
                  color: Colors.white,
                  photos: [
                    "assets/Bell Pepper Red.png",
                    "assets/Ginger.png",
                    "assets/Fresh Broccoli.webp",
                  ],
                  nameproduct: ["Bell Pepper Red", "Ginger", "Fresh Broccoli"],
                  amountproduct: [
                    "250gm, Priceg",
                    "250gm, Priceg",
                    "250gm, Priceg",
                  ],
                  countitem: 3,
                ),
                SizedBox(height: 30),
                Department(textdepart: "Groceries", textseeall: "See all"),
                SizedBox(height: 20),

                SizedBox(
                  height: 105,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (contaxt, index) {
                      return Container(
                        width: 248.1865234375,
                        padding: EdgeInsets.symmetric(horizontal: 40),
                        decoration: BoxDecoration(
                          color: index == 0
                              ? Color(0xffF8A44C)
                              : Color(0xff53B175),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              index == 0
                                  ? "assets/Pulses.png"
                                  : "assets/Rice.png",
                            ),
                            Text(
                              index == 0 ? "Pulses" : "Rice",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff3E423F),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 15),
                    itemCount: 2,
                  ),
                ),

                SizedBox(height: 20),
                CardScroll(
                  widthbox: 173.32,
                  color: Colors.white,
                  photos: [
                    "assets/Beef Bone.png",
                    "assets/Broiler Chicken.png",
                    "assets/Fresh Fish.png",
                  ],
                  nameproduct: ["Beef Bone", "Broiler Chicken", "Fresh Fish"],
                  amountproduct: ["1kg, Priceg", "1kg, Priceg", "1kg, Priceg"],
                  countitem: 3,
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xff181725),
        ),

        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/Shop.png"),
            label: "Shop",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.manage_search_outlined, color: Colors.black),

            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline, color: Colors.black),
            label: "Favourite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, color: Colors.black),
            label: "account",
          ),
        ],
      ),
    );
  }
}

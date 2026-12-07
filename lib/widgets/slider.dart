import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomeSlider extends StatelessWidget {
  const HomeSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 2),
        viewportFraction: 1,
        autoPlayCurve: Curves.decelerate,
        height: 115.0,
      ),
      items: image.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: .cover,
                  image: Image.asset(i).image,
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}

List<String> image = [
  "assets/banner.png",
  "assets/banner2.png",
  "assets/banner3.png",
  "assets/banner4.png",
];

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeSlider extends StatefulWidget {
  const HomeSlider({super.key});

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  int acttiveindex = 0;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .bottomCenter,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 2),
            viewportFraction: 1,
            autoPlayCurve: Curves.decelerate,
            height: 115.0,
            onPageChanged: (index, reason) => setState(() {
              acttiveindex = index;
            }),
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
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AnimatedSmoothIndicator(
            activeIndex: acttiveindex,
            count: image.length,
            effect: ExpandingDotsEffect(activeDotColor: Color(0xff53B175)),
          ),
        ),
      ],
    );
  }
}

List<String> image = [
  "assets/banner.png",
  "assets/banner2.png",
  "assets/banner3.png",
  "assets/banner4.png",
];

import 'package:flutter/material.dart';

class CardScroll extends StatelessWidget {
  const CardScroll({super.key, required this.widthbox, required this.color, required this.photos, required this.nameproduct, required this.amountproduct, required this.countitem});

  final double widthbox;
  final Color color;
  final List<String> photos;
  final List<String> nameproduct;
  final List<String> amountproduct;
  final int countitem;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 248.51,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Container(
            width: 173.32,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: Color(0xffE2E2E2)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: SizedBox(
                    height: 110,
                    width: 140,
                    child: Image.asset(
                      index == 0
                          ? photos[0]
                          : index == 1
                          ? photos[1]
                          : photos[2],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  index == 0
                      ? nameproduct[0]
                      : index == 1
                      ? nameproduct[1]
                      : nameproduct[2],
                  style: TextStyle(fontSize: 16, color: Color(0xff181725)),
                ),
                SizedBox(height: 5),
                Text(
                  index == 0
                      ? amountproduct[0]
                      : index == 1
                      ? amountproduct[1]
                      : amountproduct[2],
                  style: TextStyle(color: Color(0xff7C7C7C)),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$4.99",
                      style: TextStyle(
                        color: Color(0xff181725),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xff53B175),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),
                      padding: EdgeInsets.all(14.33),
                      child: Icon(Icons.add, size: 25, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(width: 20),
        itemCount: countitem,
      ),
    );
  }
}

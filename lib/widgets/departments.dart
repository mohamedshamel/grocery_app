import 'package:flutter/material.dart';

class Department extends StatelessWidget {
  const Department({super.key, required this.textdepart, required this.textseeall});

  final String textdepart,textseeall;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          textdepart,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xff181725),
          ),
        ),
        Text(
          textseeall,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Color(0xff53B175),
          ),
        ),
      ],
    );
  }
}

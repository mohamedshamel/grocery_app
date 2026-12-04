import 'package:flutter/material.dart';

class ContextSheetBottom extends StatelessWidget {
  const ContextSheetBottom({
    super.key,
    required this.text,
    required this.widget,
  });
  final String text;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xff7C7C7C),
            ),
          ),
        ),
        widget,
        SizedBox(width: 15),
        Icon(Icons.arrow_forward_ios),
      ],
    );
  }
}

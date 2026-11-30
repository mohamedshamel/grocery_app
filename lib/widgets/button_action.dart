import 'package:flutter/material.dart';

class ButtonAction extends StatelessWidget {
  const ButtonAction({
    super.key,
    required this.color,
    required this.text,
    this.iconData,
    this.coloricon,
    this.textcolor,
    required this.margin
  });
  final Color color;
  final Color? coloricon;
  final Color? textcolor;
  final double margin;

  final String text;
  final IconData? iconData;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(margin),

      padding: EdgeInsets.symmetric(vertical: 24.5),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.17),
        child: Row(
          children: [
            if (iconData != null)
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Icon(iconData, color: coloricon),
              ),

            Expanded(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textcolor,

                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

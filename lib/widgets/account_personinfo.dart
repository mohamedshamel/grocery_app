

import 'package:flutter/material.dart';

class AccountPersonInfo extends StatelessWidget {
  const AccountPersonInfo({super.key, required this.image, required this.name, required this.mail, required this.iconData});
final String image;
    final String name;
    final String mail;
    final IconData iconData;
  @override
  Widget build(BuildContext context) {
   
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(27),

          child: Image.asset(image, fit: BoxFit.cover),
        ),
        SizedBox(width: 20.16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                     name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff181725),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Icon(iconData, color: Color(0xff53B175)),
                ],
              ),
              Text(
                mail,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xff7C7C7C),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

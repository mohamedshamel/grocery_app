
import 'package:flutter/material.dart';

class Accountinfo extends StatelessWidget {
  const Accountinfo({
    super.key,
    required this.iconname,
    required this.dataname,
  });
  final IconData iconname;
  final String dataname;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
      child: Row(
        children: [
          Icon(iconname, color: Color(0xff181725)),
          SizedBox(width: 21),
          Expanded(
            child: Text(
              dataname,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Color(0xff181725),
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Color(0xff181725)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class Conterscreen extends StatefulWidget {
  const Conterscreen({super.key});

  @override
  State<Conterscreen> createState() => _ConterscreenState();
}

class _ConterscreenState extends State<Conterscreen> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              mainAxisAlignment: .spaceEvenly,
              crossAxisAlignment: .center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      counter++;
                    });
                  },
                  icon: Icon(Icons.add, size: 50),
                ),
                Text(counter.toString(), style: TextStyle(fontSize: 50)),
                IconButton(
                  onPressed: () {
                    if (counter > 0) {
                      setState(() {
                        counter--;
                      });
                    }
                    ;
                  },
                  icon: Icon(Icons.remove, size: 50),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:grothy_app/widgets/button_action.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  bool ischeck = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.close),
        ),
        title: Text("Filter"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(color: Color(0xffF2F3F2)),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Categories",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
              ),
              ...categories.keys.map((item) {
                return CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(item),
                  activeColor: Color(0xff53B175),
                  value: categories[item],
                  onChanged: (value) {
                    setState(() {
                      categories[item] = value!;
                    });
                  },
                );
              }).toList(),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Brand",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
              ),
              ...brand.keys.map((item) {
                return CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(item),
                  activeColor: Color(0xff53B175),
                  value: brand[item],

                  onChanged: (value) {
                    setState(() {
                      brand[item] = value!;
                    });
                  },
                );
              }).toList(),
              SizedBox(height: 20),
              ButtonAction(
                color: Color(0xff53B175),
                text: "Apply Filter",
                margin: 5,
                textcolor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Map<String, bool> categories = {
  "Eggs": false,
  "Fast Food": false,
  "Pasta": false,
  "Chips": false,
};
Map<String, bool> brand = {
  "Individual Callection": false,
  "Cocola": false,
  "Ifad": false,
  "Kazi Farmas": false,
};

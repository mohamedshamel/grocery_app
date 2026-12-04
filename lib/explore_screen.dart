import 'package:flutter/material.dart';
import 'package:grothy_app/widgets/model_product.dart';

class Explorecreen extends StatelessWidget {
  const Explorecreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),

        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 8),
              Text(
                "Find Products",
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
              ),
              SizedBox(height: 30),
              TextFormField(
                decoration: InputDecoration(
                  fillColor: Color(0xffF2F3F2),
                  filled: true,

                  prefixIcon: Icon(Icons.search, color: Colors.black),
                  hintText: "Search Store",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xff7C7C7C),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 15),

              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: .71,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) =>
                      DepermantProduct(findProd: baseitems[index]),
                  itemCount: baseitems.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DepermantProduct extends StatelessWidget {
  const DepermantProduct({super.key, required this.findProd});
  final FindProd findProd;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (findProd.page != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => findProd.page!),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 25, horizontal: 25),
        decoration: BoxDecoration(
          color: findProd.contanircolor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Color(0xFF53b175b2)),
        ),
        child: Column(
          children: [
            Image.asset(findProd.image),
            SizedBox(height: 20),
            Text(findProd.prodname),
          ],
        ),
      ),
    );
  }
}

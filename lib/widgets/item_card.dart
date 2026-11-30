import 'package:flutter/material.dart';
import 'package:grothy_app/widgets/model_product.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.productModel});

  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 173.32,
      decoration: BoxDecoration(
        color: productModel.color,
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
              child: SizedBox(
                width: 50,
                height: 50,
                child: Image.asset(productModel.image),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            productModel.nameproduct,
            style: TextStyle(fontSize: 16, color: Color(0xff181725)),
          ),
          SizedBox(height: 5),
          Text(
            productModel.amountproduct,
            style: TextStyle(color: Color(0xff7C7C7C)),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${productModel.price}",
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color(0xff53B175),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Color(0xffE2E2E2)),
                ),
                padding: EdgeInsets.all(14.33),
                child: Icon(Icons.add, size: 9, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:grothy_app/widgets/button_action.dart';
import 'package:grothy_app/widgets/model_product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 8),
          Center(
            child: Text(
              "My Cart",
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
            ),
          ),
          SizedBox(height: 32.17),
          Divider(),
          SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  CartItem(productModel: allprodct[index]),

              itemCount: allprodct.length,
              separatorBuilder: (context, index) =>
                  Divider(height: 20, indent: 25, endIndent: 25),
            ),
          ),
          SizedBox(height: 20),
          Divider(),

          ButtonAction(
            margin: 25,
            color: Color(0xff53B175),
            text: 'Add All To Cart',
            textcolor: Colors.white,
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.productModel});
  final ProductModel productModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          SizedBox(height: 30),
          Image.asset(productModel.image),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productModel.nameproduct,
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                ),
                Text(
                  productModel.amountproduct,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xff7C7C7C),
                  ),
                ),
                SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffF0F0F0)),
                      ),
                      child: Icon(Icons.remove),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "1",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffF0F0F0)),
                      ),
                      child: Icon(Icons.add, color: productModel.color),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Column(
            children: [
              Icon(Icons.close, color: Color(0xffB3B3B3)),
              SizedBox(height: 50),
              Text("\$${productModel.price}"),
            ],
          ),
        ],
      ),
    );
  }
}

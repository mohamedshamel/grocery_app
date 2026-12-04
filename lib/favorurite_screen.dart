import 'package:flutter/material.dart';
import 'package:grothy_app/widgets/button_action.dart';
import 'package:grothy_app/widgets/dialog_erro.dart';
import 'package:grothy_app/widgets/model_product.dart';

class FavoruriteScreen extends StatelessWidget {
  const FavoruriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Center(
            child: Text(
              "Favorurite",
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  FavoiItem(productModel: drinkproduct[index]),
              separatorBuilder: (context, index) =>
                  Divider(height: 20, indent: 20, endIndent: 20),
              itemCount: drinkproduct.length,
            ),
          ),
          // FavoiItem(),
          InkWell(
            onTap: () {
              showDialog(context: context, builder: (context) => DialogErro());
            },

            child: ButtonAction(
              margin: 25,
              color: Color(0xff53B175),
              text: 'Add All To Cart',
              textcolor: Colors.white,
            ),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}

class FavoiItem extends StatelessWidget {
  const FavoiItem({super.key, required this.productModel});
  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        children: [
          Divider(),
          Image.asset(productModel.image),

          Expanded(
            child: Column(
              children: [
                Text(
                  productModel.nameproduct,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                Text(
                  productModel.amountproduct,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xff7C7C7C),
                  ),
                ),
              ],
            ),
          ),
          Text("\$${productModel.price}"),
          SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}


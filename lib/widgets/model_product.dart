import 'package:flutter/material.dart';
import 'package:grothy_app/beverages_screen.dart';

class ProductModel {
  Color? color;
  String image;
  String nameproduct;
  String amountproduct;
  double price;

  ProductModel({
    this.color,
    required this.image,
    required this.nameproduct,
    required this.amountproduct,
    required this.price,
  });
}

List<ProductModel> allprodct = [
  ProductModel(
    color: Color(0xff53B175),
    image: "assets/Bell Pepper Red.png",
    nameproduct: "Bell Pepper Red",
    amountproduct: "1kg, Price",
    price: 2.99,
  ),
  ProductModel(
    color: Color(0xff53B175),
    image: "assets/EggChickenRed.png",
    nameproduct: "Egg Chicken Red",
    amountproduct: "4pcs, Price",
    price: 3,
  ),
  ProductModel(
    color: Color(0xff53B175),
    image: "assets/bananas.png",
    nameproduct: "Organic Bananas",
    amountproduct: "12kg, Price",
    price: 2,
  ),
  ProductModel(
    color: Color(0xff53B175),
    image: "assets/Ginger.png",
    nameproduct: "Ginger",
    amountproduct: "250gm, Price",
    price: 1.99,
  ),
];
List<ProductModel> drinkproduct = [
  ProductModel(
    image: "assets/SpriteCan.png",
    nameproduct: "Sprite Can",
    amountproduct: "325ml, Price",
    price: 1.50,
  ),
  ProductModel(
    image: "assets/Diet Coke.png",
    nameproduct: "Diet Coke",
    amountproduct: "325ml, Price",
    price: 1.99,
  ),
  ProductModel(
    image: "assets/Apple & Grape Juice.png",
    nameproduct: "Apple & Grape Juice",
    amountproduct: "325ml, Price",
    price: 15.50,
  ),
  ProductModel(
    image: "assets/orange.png",
    nameproduct: "Orenge Juice",
    amountproduct: "325ml, Price",
    price: 15.99,
  ),
  ProductModel(
    image: "assets/Coca Cola Can.png",
    nameproduct: "Coca Cola Can",
    amountproduct: "325ml, Price",
    price: 4.99,
  ),
  ProductModel(
    image: "assets/Pepsi Can .png",
    nameproduct: "Pepsi Can ",
    amountproduct: "325ml, Price",
    price: 4.99,
  ),
];
List<ProductModel> egg_prodcts =[

]
;

class FindProd {
  String image;
  Widget? page;
  String prodname;
  Color contanircolor;
  FindProd({
    this.page,
    required this.image,
    required this.prodname,
    required this.contanircolor,
  });
}

List<FindProd> baseitems = [
  FindProd(
    image: "assets/Frash Fruits & Vegetable.png",
    prodname: "Frash Fruits& Vegetable",
    contanircolor: Color(0xff53B175B2),
  ),
  FindProd(
    image: "assets/oil.png",
    prodname: "Cooking Oil& Ghee",
    contanircolor: Color(0xffF8A44CB2),
  ),
  FindProd(
    image: "assets/Fish.png",
    prodname: "Meat & Fish",
    contanircolor: Color(0xffF7A593),
  ),
  FindProd(
    image: "assets/snacks.png",
    prodname: "Bakery & Snacks",
    contanircolor: Color(0xffD3B0E0),
  ),
  FindProd(
    image: "assets/milk.png",
    prodname: "Dairy & Eggs",
    contanircolor: Color(0xffFDE598),
  ),
  FindProd(
    image: "assets/behaver.png",
    prodname: "Beverages",
    contanircolor: Color(0xffB7DFF5),
    page: BeveragesScreen(),
  ),
];
List<ProductModel> eggproduct = [
  ProductModel(
    image: "assets/Egg Chicken Red.png",
    nameproduct: "Egg Chicken Red",
    amountproduct: "4pcs, Price",
    price: 1.99,
  ),
  ProductModel(
    image: "assets/Egg Chicken White.png",
    nameproduct: "Egg Chicken White",
    amountproduct: "180g, Price",
    price: 1.50,
  ),
  ProductModel(
    image: "assets/Egg Pasta.png",
    nameproduct: "Egg Pasta",
    amountproduct: "30gm, Price",
    price: 15.99,
  ),
  ProductModel(
    image: "assets/Egg Noodles.png",
    nameproduct: "Egg Noodles",
    amountproduct: "2L, Price",
    price: 15.99,
  ),
  ProductModel(
    image: "assets/Mayonnaise Eggless.png",
    nameproduct: "Mayonnaise Eggless",
    amountproduct: "473ml, Price",
    price: 4.99,
  ),
  ProductModel(
    image: "assets/Egg Noodles 2.png",
    nameproduct: "Egg Noodles",
    amountproduct: "250g, Price",
    price: 3.99,
  ),
];
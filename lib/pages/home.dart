import 'package:flutter/material.dart';
import 'package:lab/widgets/banner.dart';
import 'package:lab/widgets/category.dart';
import 'package:lab/widgets/product.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shoppy"),
        backgroundColor: Colors.blue,
        actions: [_buildCartIcon(context), _buildProfileIcon(context)],
      ),

      drawer: Drawer(backgroundColor: Colors.green),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection:
                  Axis.horizontal, // adds horizontal scrolling to row
              children: [
                MyBanner(
                  title: "order now with promo",
                  bannerColor: Colors.blue,
                ),
                MyBanner(title: "new product", bannerColor: Colors.red),
                MyBanner(
                  title: "black friday comming",
                  bannerColor: Colors.green,
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(10.0),
            child: Text(
              "Categories",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Category(name: "Car"),
                Category(name: "Phone"),
                Category(name: "Shoe"),
                Category(name: "home"),
                Category(name: "c"),
              ],
            ),
          ),

          Text("Recommended"),

          Product(name: "product 1", price: 29.99, rating: 4),
          Product(name: "product 2", price: 59.99, rating: 5),
          Product(name: "product 3", price: 19.99, rating: 3),
          Product(name: "product 4", price: 99.99, rating: 4),
          Product(name: "product 5", price: 49.99, rating: 5),
          Product(name: "product 6", price: 39.99, rating: 4),
          Product(name: "product 7", price: 24.99, rating: 3),
        ],
      ),
    );
  }
}

Widget _buildCartIcon(BuildContext context) {
  return Stack(
    children: [
      Container(
        padding: EdgeInsets.only(right: 16), // to give some space from the edge
        child: IconButton(
          onPressed: () {
            print("Shopping cart icon clicked");
            Navigator.of(context).pushNamed("/cart");
          },
          icon: Icon(Icons.shopping_cart_checkout),
        ),
      ),
      Positioned(
        right: 0,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text("3+"),
        ),
      ),
    ],
  );
}

Widget _buildProfileIcon(BuildContext context) {
  return IconButton(
    onPressed: () {
      Navigator.of(context).pushNamed("/profile");
    },
    icon: Image.network(
      width: 36,
      height: 36,
      "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=400",
    ),
  );
}

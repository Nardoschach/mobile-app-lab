import 'package:flutter/material.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Shoppy"),
          backgroundColor: Colors.blue,
          // leading: Icon(Icons.menu), // remove this if you add a drawer
          actions: [
            // Icon(Icons.shopping_cart_checkout),
            _buildCartIcon(),
            _buildProfileIcon(),
          ],
        ),
        /**
         *  
         *  specifying drawer on scaffold will automatically 
         *  add a menu button on top app bar (NOTE: remove leading if you add drawer )
         * 
         */
        drawer: Drawer(backgroundColor: Colors.green),
        body: ListView(
          // if you used column, you will lose scrolling effect, try replacing it with column and see that
          scrollDirection: Axis.vertical,
          // crossAxisAlignment: CrossAxisAlignment.start,   // uncomment it if u use a column
          children: [
            /**
             *  arranges the advertisement banners in horizontal row
             *  but overflows
             */

            // Row(
            //   children: [
            //     Banner(title: "order now with promo", bannerColor: Colors.blue),
            //     Banner(title: "new product", bannerColor: Colors.red),
            //     Banner(
            //       title: "black friday comming",
            //       bannerColor: Colors.green,
            //     ),
            //   ],
            // ),

            /**
             * list view adds scrolling effect to a row,
             * BUT, using list view in a column leads to rendering error
             * Solution => wrap list view with Container or SizedBox and specify height
             * uncommet the following and observe
             */

            // ListView(
            //   children: [
            //     Banner(title: "order now with promo", bannerColor: Colors.blue),
            //     Banner(title: "new product", bannerColor: Colors.red),
            //     Banner(
            //       title: "black friday comming",
            //       bannerColor: Colors.green,
            //     ),
            //   ],
            // ),

            /**
             *  sized box will prevent List view from having infinite height
             */
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection:
                    Axis.horizontal, // adds horizontal scrolling to row
                children: [
                  Banner(
                    title: "order now with promo",
                    bannerColor: Colors.blue,
                  ),
                  Banner(title: "new product", bannerColor: Colors.red),
                  Banner(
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

            // categories lisitinq

            //  ListView(
            //    scrollDirection: Axis.horizontal,
            //    children: [
            //      _buildCategory(name: "Car"),
            //      _buildCategory(name: "Phone"),
            //      _buildCategory(name: "Shoe"),
            //      _buildCategory(name: "home"),
            //      _buildCategory(name: "c"),
            //    ],
            //  ),
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategory(name: "Car"),
                  _buildCategory(name: "Phone"),
                  _buildCategory(name: "Shoe"),
                  _buildCategory(name: "home"),
                  _buildCategory(name: "c"),
                ],
              ),
            ),

            Text("Recommended"),

            _buildProduct(name: "product 1", price: 29.99, rating: 4),
            _buildProduct(name: "product 2", price: 59.99, rating: 5),
            _buildProduct(name: "product 3", price: 19.99, rating: 3),
            _buildProduct(name: "product 4", price: 99.99, rating: 4),
            _buildProduct(name: "product 5", price: 49.99, rating: 5),
            _buildProduct(name: "product 6", price: 39.99, rating: 4),
            _buildProduct(name: "product 7", price: 24.99, rating: 3),
          ],
        ),
      ),
    );
  }
}

// a function that return a contain that represent a category

Widget _buildCategory({required String name}) {
  return Container(
    padding: EdgeInsets.all(8.0),
    margin: EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black, width: 2),
      borderRadius: BorderRadius.circular(8.0),
    ),
    child: Column(
      children: [
        Image.network(
          width: 100,
          height: 80,
          "https://media.istockphoto.com/id/1350560575/photo/pair-of-blue-running-sneakers-on-white-background-isolated.jpg?s=612x612&w=0&k=20&c=A3w_a9q3Gz-tWkQL6K00xu7UHdN5LLZefzPDp-wNkSU=",
        ),
        Text(name),
      ],
    ),
  );
}

// create a function that represent a product

/**
   * 
   *  one way to refactor repeated code is to create functions that return widgets
   *  any function that return a widget can be used inside build method
   */
Widget _buildProduct({
  required String name,
  required double price,
  required int rating,
}) {
  return Container(
    padding: EdgeInsets.all(8),
    margin: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black, width: 2),
      borderRadius: BorderRadius.circular(16.0),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.network(
          width: 100,
          "https://media.istockphoto.com/id/1350560575/photo/pair-of-blue-running-sneakers-on-white-background-isolated.jpg?s=612x612&w=0&k=20&c=A3w_a9q3Gz-tWkQL6K00xu7UHdN5LLZefzPDp-wNkSU=",
        ),
        Column(children: [Text(name), Text("\$${price}")]),
        Text("${rating}/5"),
      ],
    ),
  );
}

Widget _buildCartIcon() {
  return Stack(
    children: [
      Container(
        padding: EdgeInsets.only(right: 16), // to give some space from the edge
        child: IconButton(
          onPressed: () {
            print("Shopping cart icon clicked");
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

Widget _buildProfileIcon() {
  return IconButton(
    onPressed: () {
      print("profile icon clicked");
    },
    icon: Image.network(
      width: 36,
      height: 36,
      "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=400",
    ),
  );
}

/**
  * 
  *  a custom banner widget,
   * this is another way of creating reusable components in flutter
   * any class that extends stateless or stateful widget can be used as a widget
  * as long as it implements build method
  */

class Banner extends StatelessWidget {
  String title;
  Color bannerColor;

  Banner({required this.title, required this.bannerColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.0,
      width: 300,
      padding: EdgeInsets.all(30),
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bannerColor,
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Text(title),
    );
  }
}

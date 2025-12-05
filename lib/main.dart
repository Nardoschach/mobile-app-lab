import 'package:flutter/material.dart';
import 'package:lab/pages/cart.dart';
import 'package:lab/pages/home.dart';
import 'package:lab/pages/profile.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: HomePage(),
      routes: {
        "/": (context) => HomePage(),
        "/cart": (context) => CartPage(),
        "/profile": (context) => ProfilePage(),
      },
    );
  }
}

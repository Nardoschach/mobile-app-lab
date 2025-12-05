import 'package:flutter/material.dart';

class MyBanner extends StatelessWidget {
  String title;
  Color bannerColor;

  MyBanner({required this.title, required this.bannerColor});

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

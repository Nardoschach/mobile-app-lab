import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  final String name;

  Category({required this.name});
  @override
  Widget build(BuildContext context) {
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
}

import 'package:flutter/material.dart';

class Product extends StatefulWidget {
  final int rating;
  final double price;
  final String name;

  Product({required this.name, required this.price, required this.rating});

  @override
  State<StatefulWidget> createState() {
    return _ProductState();
  }
}

class _ProductState extends State<Product> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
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
          Column(children: [Text(widget.name), Text("\$${widget.price}")]),
          Text("${widget.rating}/5"),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    count--;
                  });
                },
                icon: Icon(Icons.remove),
              ),
              Text("$count"),
              IconButton(
                onPressed: () {
                  setState(() {
                    count++;
                  });
                },
                icon: Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

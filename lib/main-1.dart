import 'package:flutter/material.dart';

void main() {
  runApp(App());
}

// widget class

class App extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _AppState();
  }
}

// state class

class _AppState extends State<App> {
  int count = 1;

  @override
  void initState() {
    super.initState();

    print("from init");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Text("$count"),
            TextButton(
              onPressed: () {
                setState(() {
                  count++;
                });
                // print("before : $count");
                // count++;
              },
              child: Text("increase"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  count--;
                });
              },
              child: Text("decrease"),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Column and Row Layout',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  Widget coloredSquare(Color color, String text) {
    return Container(
      width: 80,
      height: 80,
      alignment: Alignment.center,
      color: color,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget largeContainer() {
    return Container(
      width: double.infinity,
      height: 100,
      alignment: Alignment.center,
      color: Colors.orange,
      child: Text(
        'Large Container',
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget smallRect(Color color, String text) {
    return Container(
      width: 120,
      height: 50,
      alignment: Alignment.center,
      color: color,
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 18)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Column and Row Layout'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                coloredSquare(Colors.red, '1'),
                coloredSquare(Colors.green, '2'),
                coloredSquare(Colors.blue, '3'),
              ],
            ),
            SizedBox(height: 40),
            largeContainer(),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                smallRect(Colors.purple, 'Left'),
                SizedBox(width: 20),
                smallRect(Colors.teal, 'Right'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

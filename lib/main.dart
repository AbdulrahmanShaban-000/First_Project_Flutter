import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.indigo,
        appBar: AppBar(
          title: Center(
            child: Text(
              "Difference Game",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30.0,
              ),
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 25, 70, 115),
        ),
        body: game(),
      ),
    ),
  );
}

class game extends StatefulWidget {
  const game({super.key});

  @override
  State<game> createState() => _gameState();
}

class _gameState extends State<game> {
  int num1 = 1;
  int num2 = 1;
  void changeImage() {
    num1 = Random().nextInt(8) + 1;
    num2 = Random().nextInt(8) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Center(
          child: Text(
            num1 == num2 ? "Correct !!" : "Try agin :(",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 50.0,
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      changeImage();
                    });
                    print('Hello World left');
                  },
                  child: Image.asset("images/image-$num1.png"),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      changeImage();
                    });
                    print('Hello World right');
                  },
                  child: Image.asset("images/image-$num2.png"),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

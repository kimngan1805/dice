import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false, // Tắt chữ debug ở góc
        home: BallPage(),
      ),
    );

class BallPage extends StatelessWidget {
  const BallPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        centerTitle: true,
        title: const Text(
          'Roll Dice App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4A148C), 
              Color(0xFF1A237E), 
            ],
          ),
        ),
        child: const Dice(),
      ),
    );
  }
}

class Dice extends StatefulWidget {
  const Dice({Key? key}) : super(key: key);

  @override
  _BallState createState() => _BallState();
}

class _BallState extends State<Dice> {
  int indexDiceOne = 1;
  int indexDiceTwo = 1;

  void rollDice() {
    setState(() {
      // Đã sửa thành 6 để quay đúng từ 1 đến 6 nhé Ngân
      indexDiceOne = Random().nextInt(6) + 1;
      indexDiceTwo = Random().nextInt(6) + 1;
    });
  }

  // Ma trận bộ lọc màu Trắng Đen (Grayscale Matrix)
  final ColorFilter greyscaleFilter = const ColorFilter.matrix(<double>[
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0,      0,      0,      1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: rollDice, 
                    child: Padding(
                      padding: const EdgeInsets.all(12.0), 
                      // Bọc Image.asset vào trong ColorFiltered
                      child: ColorFiltered(
                        colorFilter: greyscaleFilter,
                        child: Image.asset(
                          'assets/images/dice-$indexDiceOne.png',
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: rollDice,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      // Bọc Image.asset vào trong ColorFiltered
                      child: ColorFiltered(
                        colorFilter: greyscaleFilter,
                        child: Image.asset(
                          'assets/images/dice-$indexDiceTwo.png',
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 50), 

          ElevatedButton(
            onPressed: rollDice,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber[400], 
              foregroundColor: Colors.black87, 
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), 
              ),
              elevation: 5, 
            ),
            child: const Text('ROLL IT!'),
          ),
        ],
      ),
    );
  }
}
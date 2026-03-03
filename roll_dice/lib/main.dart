import 'package:flutter/material.dart';
import 'screens/dice_shaker_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shake & Tap Dice',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DiceShakerScreen(),
    );
  }
}
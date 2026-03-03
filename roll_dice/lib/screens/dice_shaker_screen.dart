import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'history_screen.dart';
import '../CustomIcons/CustomIcons.dart';

class DiceShakerScreen extends StatefulWidget {
  @override
  _DiceShakerScreenState createState() => _DiceShakerScreenState();
}

class _DiceShakerScreenState extends State<DiceShakerScreen> {
  int diceValue = 1;
  int maxSides = 6;
  List<int> history = [];
  double lastX = 0, lastY = 0, lastZ = 0;
  DateTime? lastShake;

  @override
  void initState() {
    super.initState();
    accelerometerEventStream().listen(_onAccelerometerEvent);
  }

  void _onAccelerometerEvent(AccelerometerEvent event) {
    final x = event.x;
    final y = event.y;
    final z = event.z;
    final diff = ((x - lastX).abs() + (y - lastY).abs() + (z - lastZ).abs()) / 3;

    if (diff > 15 && (lastShake == null || DateTime.now().difference(lastShake!) > Duration(milliseconds: 500))) {
      _rollDice();
      lastShake = DateTime.now();
    }

    lastX = x;
    lastY = y;
    lastZ = z;
  }

  void _rollDice() {
    setState(() {
      diceValue = (DateTime.now().millisecond % maxSides) + 1;
      history.add(diceValue);
      if (history.length > 10) history.removeAt(0);
    });
  }

  @override
  Widget build(BuildContext context) {
    IconData getDiceIcon(int value) {
      switch (value) {
        case 1: return CustomIcons.dice_one;
        case 2: return CustomIcons.dice_two;
        case 3: return CustomIcons.dice_three;
        case 4: return CustomIcons.dice_four;
        case 5: return CustomIcons.dice_five;
        case 6: return CustomIcons.dice_six;
        default: return CustomIcons.dice_one;
      }
    }
    
    return Scaffold(
      appBar: AppBar(title: Text('Shake & Tap Dice')),
      body: Stack(
        children: [
          GestureDetector(
            onTap: _rollDice,
            onDoubleTap: () => setState(() => diceValue = 1),
            onPanUpdate: (DragUpdateDetails details) {
              if (details.delta.dx.abs() > details.delta.dy.abs()) {
                if (details.delta.dx > 3) {
                  setState(() => maxSides = 6);
                } else if (details.delta.dx < -3) {
                  setState(() => maxSides = 10);
                }
              } else if (details.delta.dy.abs() > details.delta.dx.abs()) {
                if (details.delta.dy < -3) {
                  Navigator.push(context, MaterialPageRoute(builder: (ctx) => HistoryScreen(history)));
                }
              }
            },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(getDiceIcon(diceValue), size: 100, color: Colors.blue),
                    SizedBox(height: 20),
                    Text(
                      diceValue.toString(),
                      style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    Text("Modalità: $maxSides facce", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
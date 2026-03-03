import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'history_screen.dart';
import '../CustomIcons/CustomIcons.dart';

class DiceShakerScreen extends StatefulWidget {
  @override
  _DiceShakerScreenState createState() => _DiceShakerScreenState();
}

class _DiceShakerScreenState extends State<DiceShakerScreen> {
  int numberOfDice = 1;
  int bonus = 0;
  List<int> rollResults = [];
  String totalResult = "";
  List<String> history = [];
  double lastX = 0, lastY = 0, lastZ = 0;
  DateTime? lastShake;

  @override
  void initState() {
    super.initState();
    _loadHistory();
    accelerometerEventStream().listen(_onAccelerometerEvent);
  }

  Future<void> _loadHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      history = prefs.getStringList('history') ?? [];
    });
  }

  Future<void> _saveHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('history', history);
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
    List<int> results = [];
    int sum = 0;

    for (int i = 0; i < numberOfDice; i++) {
      int result = (DateTime.now().millisecond + i) % 6 + 1;
      results.add(result);
      sum += result;
    }

    int finalResult = sum + bonus;
    String resultString = "Dadi: ${results.join(', ')} | Somma: $sum | Bonus: $bonus | Totale: $finalResult";

    setState(() {
      rollResults = results;
      totalResult = finalResult.toString();
      history.insert(0, resultString);
      if (history.length > 10) history.removeLast();
    });

    _saveHistory();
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
      backgroundColor: Color(0xFF0A192F),
      appBar: AppBar(
        backgroundColor: Color(0xFF32CD32),
        foregroundColor: Colors.black,
        title: Text('Dice Roll', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: _rollDice,
        onDoubleTap: () => setState(() {
          rollResults = [];
          totalResult = "";
        }),
        onPanUpdate: (DragUpdateDetails details) {
          if (details.delta.dx.abs() > details.delta.dy.abs()) {
            if (details.delta.dx > 3) {
              setState(() => numberOfDice = (numberOfDice - 1).clamp(1, 10));
            } else if (details.delta.dx < -3) {
              setState(() => numberOfDice = (numberOfDice + 1).clamp(1, 10));
            }
          } else if (details.delta.dy.abs() > details.delta.dx.abs()) {
            if (details.delta.dy < -3) {
              Navigator.push(context, MaterialPageRoute(builder: (ctx) => HistoryScreen(history)));
            }
          }
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0A192F), Color(0xFF1B3A4B)],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (rollResults.isNotEmpty)
                  Wrap(
                    spacing: 10,
                    children: rollResults.map((value) => Icon(
                          getDiceIcon(value),
                          size: 60,
                          color: Color(0xFF32CD32),
                        )).toList(),
                  )
                else
                  Icon(Icons.casino, size: 100, color: Color(0xFF32CD32)),

                SizedBox(height: 20),

                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(colors: [Color(0xFF32CD32), Color(0xFF00BFFF)]),
                  ),
                  child: Text(
                    totalResult.isNotEmpty ? "TOTALE: $totalResult" : "TOCCA PER LANCIARE",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                SizedBox(height: 30),

                Card(
                  color: Color(0xFF1E3A5F),
                  elevation: 8,
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: Color(0xFF32CD32)),
                          onPressed: () => setState(() => numberOfDice = (numberOfDice - 1).clamp(1, 10)),
                        ),
                        Text(
                          "Dadi: $numberOfDice",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                        IconButton(
                          icon: Icon(Icons.add_circle, color: Color(0xFF32CD32)),
                          onPressed: () => setState(() => numberOfDice = (numberOfDice + 1).clamp(1, 10)),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Container(
                  width: 200,
                  child: TextField(
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      labelText: "Bonus/Malus",
                      labelStyle: TextStyle(color: Color(0xFF32CD32)),
                      filled: true,
                      fillColor: Colors.black38,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Color(0xFF32CD32)),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.white),
                    onChanged: (value) => bonus = int.tryParse(value) ?? 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
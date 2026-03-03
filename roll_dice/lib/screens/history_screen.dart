import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  final List<int> history;

  HistoryScreen(this.history);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cronologia Lanci')),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Lancio ${index + 1}: ${history[history.length - 1 - index]}'),
          );
        },
      ),
    );
  }
}
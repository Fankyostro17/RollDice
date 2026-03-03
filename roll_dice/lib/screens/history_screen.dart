import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  final List<String> history;

  HistoryScreen(this.history);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A192F),
      appBar: AppBar(
        backgroundColor: Color(0xFF32CD32),
        foregroundColor: Colors.black,
        title: Text('Cronologia Lanci', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: history.isEmpty
          ? Center(
              child: Text(
                'Nessun lancio effettuato',
                style: TextStyle(color: Color(0xFF32CD32), fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(10),
                  color: Color(0xFF1E3A5F),
                  child: ListTile(
                    title: Text(
                      history[index],
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
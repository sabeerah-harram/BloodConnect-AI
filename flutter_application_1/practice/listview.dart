import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: Attendance()));
}

class Attendance extends StatefulWidget {
  const Attendance({super.key});

  @override
  State<Attendance> createState() => _AttendanceState();
}

class _AttendanceState extends State<Attendance> {
  var arrNames = ['Ali', 'Ahmed', 'Sara', 'Ayesha', 'Sabeerah'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
        backgroundColor: Colors.blue,
      ),

      body: ListView.builder(
        itemCount: arrNames.length,
        scrollDirection: Axis.horizontal,
        itemExtent: 150,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.all(5),
            color: Colors.lightBlueAccent,
            alignment: Alignment.center,
            child: Text(arrNames[index], style: const TextStyle(fontSize: 18)),
          );
        },
      ),
    );
  }
}

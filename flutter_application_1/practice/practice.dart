import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: Scaffold(body: Counter())));
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  double num1 = 0;
  double num2 = 0;
  double result = 0;

  void add() {
    setState(() {
      result = num1 + num2;
    });
  }

  void subtract() {
    setState(() {
      result = num1 - num2;
    });
  }

  void multiply() {
    setState(() {
      result = num1 * num2;
    });
  }

  void divide() {
    setState(() {
      result = num1 / num2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(21),
                borderSide: BorderSide(color: Colors.green),
              ),
              hintText: 'Enter first number',
              contentPadding: EdgeInsets.all(20),
            ),
            onChanged: (value) {
              num1 = double.tryParse(value) ?? 0;
            },
          ),

          const SizedBox(height: 15),

          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(21),
                borderSide: BorderSide(color: Colors.green),
              ),
              hintText: 'Enter second number',
              contentPadding: EdgeInsets.all(20),
            ),
            onChanged: (value) {
              num2 = double.tryParse(value) ?? 0;
            },
          ),

          const SizedBox(height: 20),
          ElevatedButton(onPressed: add, child: const Text('Add')),

          const SizedBox(height: 20),
          ElevatedButton(onPressed: subtract, child: const Text('Subtract')),

          const SizedBox(height: 20),
          ElevatedButton(onPressed: multiply, child: const Text('Multiply')),

          const SizedBox(height: 20),
          ElevatedButton(onPressed: divide, child: const Text('Divide')),

          const SizedBox(height: 20),
          Text('Result: $result'),
        ],
      ),
    );
  }
}

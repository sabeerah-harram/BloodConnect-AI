import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      title: 'Flutter Tutorial',
      debugShowCheckedModeBanner: false,
      home: TutorialHome(),
    ),
  );
}

class TutorialHome extends StatelessWidget {
  const TutorialHome({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        centerTitle: true,
        title: const Text('BloodConnect'),
        backgroundColor: const Color.fromARGB(255, 232, 115, 106),
        actions: [Icon(Icons.search)],
      ),

      body: Center(
        child: GestureDetector(
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('MyButton was tapped!'),
              backgroundColor: Colors.blue,
            ),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              const SizedBox(width: 20),
              Container(
                width: 150,
                height: 60,
                color: Colors.orange,
                child: const Center(child: Text("item 1")),
              ),

              const SizedBox(width: 20),
              Container(
                width: 150,
                height: 60,
                color: Colors.blue,
                child: const Center(child: Text("item 2")),
              ),
              const SizedBox(width: 20),
              Container(
                width: 150,
                height: 60,
                color: Colors.green,
                child: const Center(child: Text("item 2")),
              ),
              ElevatedButton(child: const Text("Click Me"), onPressed: () {}),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => (),
        child: Text("+"),
      ),
    );
  }
}

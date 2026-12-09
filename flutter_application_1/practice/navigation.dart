import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Firstscreen()));
}

class student {
  String name;
  int age;

  student(this.age, this.name);
}

class Firstscreen extends StatefulWidget {
  const Firstscreen({Key? key}) : super(key: key);

  @override
  State<Firstscreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<Firstscreen> {
  final TextEditingController nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("First screen"),
        backgroundColor: const Color.fromARGB(255, 99, 170, 227),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 50),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter student name",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                student s = student(20, nameController.text);

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Secondscreen(s1: s)),
                );
              },
              child: Text("go to next screen"),
            ),
          ],
        ),
      ),
    );
  }
}

class Secondscreen extends StatelessWidget {
  final student s1;

  const Secondscreen({super.key, required this.s1});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second screen"),
        backgroundColor: const Color.fromARGB(255, 224, 111, 149),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Student Name: ${s1.name}"),

            SizedBox(height: 20),

            Text("Student Age: ${s1.age}"),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("go back"),
            ),
          ],
        ),
      ),
    );
  }
}

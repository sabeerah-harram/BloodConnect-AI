import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  String result = 'Checking Firebase connection...';

  @override
  void initState() {
    super.initState();
    checkConnection();
  }

  Future<void> checkConnection() async {
    try {
      // Check Firebase Core
      Firebase.app();

      // Check Firestore and write test data
      await FirebaseFirestore.instance.collection('connection_test').add({
        'message': 'BloodConnect Firebase Connected!',
        'status': 'Successful',
        'time': FieldValue.serverTimestamp(),
      });

      setState(() {
        result = 'SUCCESS!\n\nFirebase Connected!\nFirestore Connected!\nTest Data Saved!';
      });
    } catch (e) {
      setState(() {
        result = 'CONNECTION FAILED!\n\nError: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Connection Test'),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_done, size: 70, color: Colors.green),

              const SizedBox(height: 20),

              const Text(
                'BloodConnect Firebase Test',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  checkConnection();
                },
                child: const Text('Test Again'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

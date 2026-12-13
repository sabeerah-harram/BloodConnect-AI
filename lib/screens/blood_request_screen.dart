import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/blood_request.dart';
import '../services/blood_request_service.dart';

class BloodRequestScreen extends StatefulWidget {
  const BloodRequestScreen({super.key});

  @override
  State<BloodRequestScreen> createState() => _BloodRequestScreenState();
}

class _BloodRequestScreenState extends State<BloodRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _patientController = TextEditingController();
  final TextEditingController _unitsController = TextEditingController();
  final TextEditingController _hospitalController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  final BloodRequestService _requestService = BloodRequestService();

  String? selectedBloodGroup;
  String? selectedUrgency;

  bool isLoading = false;

  final List<String> bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  final List<String> urgencyLevels = ['Normal', 'Urgent', 'Emergency'];

  @override
  void dispose() {
    _patientController.dispose();
    _unitsController.dispose();
    _hospitalController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> submitRequest() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedBloodGroup == null || selectedUrgency == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select blood group and urgency.')),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login before submitting a request.'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final request = BloodRequest(
        patientName: _patientController.text.trim(),
        bloodGroup: selectedBloodGroup!,
        units: _unitsController.text.trim(),
        hospital: _hospitalController.text.trim(),
        city: _cityController.text.trim(),
        urgency: selectedUrgency!,
      );

      await _requestService.addRequest(request, user.uid);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      await showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text(
              'Request Submitted',
              style: TextStyle(
                color: Color(0xFFC62828),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: const Text(
              'Your blood request has been successfully saved.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text(
                  'OK',
                  style: TextStyle(color: Color(0xFFC62828)),
                ),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      _patientController.clear();
      _unitsController.clear();
      _hospitalController.clear();
      _cityController.clear();

      setState(() {
        selectedBloodGroup = null;
        selectedUrgency = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to submit request: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text(
          'Blood Request',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Icon(
                  Icons.bloodtype,
                  size: 65,
                  color: Color(0xFFC62828),
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  'Request Blood',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8E1717),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Patient Name
              const Text(
                'Patient Name',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: _patientController,
                decoration: inputDecoration('Enter patient name', Icons.person),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter patient name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Blood Group
              const Text(
                'Blood Group',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: selectedBloodGroup,
                decoration: inputDecoration(
                  'Select blood group',
                  Icons.bloodtype,
                ),
                items: bloodGroups.map((group) {
                  return DropdownMenuItem(value: group, child: Text(group));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedBloodGroup = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select blood group';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Units
              const Text(
                'Number of Units',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: _unitsController,
                keyboardType: TextInputType.number,
                decoration: inputDecoration(
                  'Enter number of units',
                  Icons.water_drop,
                ),
                validator: (value) {
                  final units = int.tryParse(value ?? '');

                  if (units == null || units <= 0) {
                    return 'Please enter a valid number of units';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Hospital
              const Text(
                'Hospital Name',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: _hospitalController,
                decoration: inputDecoration(
                  'Enter hospital name',
                  Icons.local_hospital,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter hospital name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // City
              const Text('City', style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 8),

              TextFormField(
                controller: _cityController,
                decoration: inputDecoration('Enter city', Icons.location_on),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter city';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Urgency
              const Text(
                'Urgency Level',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: selectedUrgency,
                decoration: inputDecoration(
                  'Select urgency',
                  Icons.priority_high,
                ),
                items: urgencyLevels.map((level) {
                  return DropdownMenuItem(value: level, child: Text(level));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedUrgency = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select urgency level';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isLoading ? null : submitRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC62828),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Submit Blood Request',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFFC62828)),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFC62828), width: 2),
      ),
    );
  }
}

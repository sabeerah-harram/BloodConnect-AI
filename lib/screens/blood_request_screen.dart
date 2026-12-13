import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/blood_request.dart';
import '../services/blood_request_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BloodRequestScreen extends StatefulWidget {
  final BloodRequest? existingRequest;

  const BloodRequestScreen({
    super.key,
    this.existingRequest,
  });
  @override
  State<BloodRequestScreen> createState() => _BloodRequestScreenState();
}

class _BloodRequestScreenState extends State<BloodRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _patientController = TextEditingController();
  final TextEditingController _unitsController = TextEditingController();
  final TextEditingController _hospitalController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  String? _bloodGroup;
  String? _urgency;

@override
void initState() {
  super.initState();

  if (widget.existingRequest != null) {
    final request = widget.existingRequest!;

    _patientController.text = request.patientName;
    _unitsController.text = request.units.toString();
    _hospitalController.text = request.hospital;
    _cityController.text = request.city;

    _bloodGroup = request.bloodGroup;
    _urgency = request.urgency;
  }
}

  @override
  void dispose() {
    _patientController.dispose();
    _unitsController.dispose();
    _hospitalController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Color _urgencyColor(String? urgency)
  
   {
    switch (urgency) {
      case 'Very Urgent':
        return Colors.red.shade900;
      case 'Urgent':
        return Colors.orange.shade800;
      default:
        return Colors.green.shade700;
        
    }
    
  }


Future<void> _submit() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  if (_bloodGroup == null || _urgency == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please select blood group and urgency'),
      ),
    );
    return;
  }

  final request = BloodRequest(
    id: widget.existingRequest?.id,
    patientName: _patientController.text.trim(),
    bloodGroup: _bloodGroup!,
    units: int.parse(_unitsController.text),
    hospital: _hospitalController.text.trim(),
    city: _cityController.text.trim(),
    urgency: _urgency!,
  );

  try {
    // Check Firebase Authentication
    final user = FirebaseAuth.instance.currentUser;

    debugPrint('Firebase User: ${user?.uid}');
    debugPrint('Firebase Email: ${user?.email}');

    final service = BloodRequestService();

    if (widget.existingRequest == null) {
      await service.addRequest(request);
    } else {
      await service.updateRequest(request);
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Request saved successfully!'),
      ),
    );

    Navigator.pop(context, request);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 228, 234),
      appBar: AppBar(
        title: const Text('Blood Request'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color(0xFFC62828), const Color(0xFFC62828)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.water_drop, color: Colors.white, size: 44),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Request Blood',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Fill in the details to request blood.',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Form card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Patient name
                      TextFormField(
                        controller: _patientController,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(
                          hintText: 'Enter patient name',
                          prefixIcon: Icon(Icons.person, color: Colors.red),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter patient name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // Blood group
                      DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.bloodtype, color: Colors.red),
                        ),
                        hint: const Text('Select blood group'),
                        items: const [
                          DropdownMenuItem(value: 'A+', child: Text('A+')),
                          DropdownMenuItem(value: 'A-', child: Text('A-')),
                          DropdownMenuItem(value: 'B+', child: Text('B+')),
                          DropdownMenuItem(value: 'B-', child: Text('B-')),
                          DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                          DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                          DropdownMenuItem(value: 'O+', child: Text('O+')),
                          DropdownMenuItem(value: 'O-', child: Text('O-')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _bloodGroup = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select blood group';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // Number of units
                      TextFormField(
                        controller: _unitsController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          hintText: 'Enter number of units',
                          prefixIcon: Icon(Icons.numbers, color: Colors.red),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter number of units';
                          }

                          if (int.parse(value) < 1) {
                            return 'Units must be at least 1';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // Hospital name
                      TextFormField(
                        controller: _hospitalController,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(
                          hintText: 'Enter hospital name',
                          prefixIcon: Icon(
                            Icons.local_hospital,
                            color: Colors.red,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter hospital name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // City or area
                      TextFormField(
                        controller: _cityController,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(
                          hintText: 'Enter city or area',
                          prefixIcon: Icon(
                            Icons.location_on,
                            color: Colors.red,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter city or area';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // Urgency
                      DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            Icons.warning_amber,
                            color: Colors.red,
                          ),
                        ),
                        hint: const Text('Select urgency'),
                        items: [
                              DropdownMenuItem(
                               value: 'Normal',
                                child: Text(
                                'Normal',
                                style: TextStyle(
                                color: _urgencyColor('Normal'),
                              ),
                                ),
                                ),
                               DropdownMenuItem(
                                  value: 'Urgent',
                                      child: Text(
                                      'Urgent',
                                      style: TextStyle(
                                 color: _urgencyColor('Urgent'),
                                     ),
                                       ),
                                      ),
                                    DropdownMenuItem(
                                   value: 'Very Urgent',
                                     child: Text(
                                   'Very Urgent',
                                    style: TextStyle(
                           color: _urgencyColor('Very Urgent'),
                            ),
                              ),
                              ),
                            ],
                        onChanged: (value) {
                          setState(() {
                            _urgency = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select urgency';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      // Submit button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: _submit,
                          icon: const Icon(Icons.send),
                          label: const Text(
                            'Submit Request',
                            style: TextStyle(fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC62828),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


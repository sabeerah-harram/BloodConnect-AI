

import 'package:flutter/material.dart';
import '../models/blood_request.dart';
import 'blood_request_screen.dart';

class BloodRequestDetailScreen extends StatelessWidget {
  final BloodRequest request;

  const BloodRequestDetailScreen({
    super.key,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Details'),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Patient: ${request.patientName}'),
                const SizedBox(height: 15),
                Text('Blood Group: ${request.bloodGroup}'),
                const SizedBox(height: 15),
                Text('Units: ${request.units}'),
                const SizedBox(height: 15),
                Text('Hospital: ${request.hospital}'),
                const SizedBox(height: 15),
                Text('City: ${request.city}'),
                const SizedBox(height: 15),
                Text('Urgency: ${request.urgency}'),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Request'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC62828),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      final updatedRequest =
                          await Navigator.push<BloodRequest>(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              BloodRequestScreen(
                            existingRequest: request,
                          ),
                        ),
                      );

                      if (updatedRequest != null && context.mounted) {
                        Navigator.pop(context, updatedRequest);
                      }
                    },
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

import 'package:flutter/material.dart';

import '../models/blood_request.dart';
import '../services/blood_request_service.dart';

class BloodRequestListScreen extends StatelessWidget {
  const BloodRequestListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BloodRequestService requestService = BloodRequestService();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text(
          'Blood Requests',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: StreamBuilder<List<BloodRequest>>(
        stream: requestService.getRequests(),

        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFC62828)),
            );
          }

          // Error
          if (snapshot.hasError) {
            return const Center(
              child: Text('Something went wrong while loading requests.'),
            );
          }

          // Get requests
          final requests = snapshot.data ?? [];

          // Empty list
          if (requests.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bloodtype, size: 75, color: Color(0xFFC62828)),
                  SizedBox(height: 15),
                  Text(
                    'No Blood Requests Yet',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC62828),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Submitted blood requests will appear here.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          // Display requests
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,

            itemBuilder: (context, index) {
              final request = requests[index];

              return Card(
                color: Colors.white,
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 15),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            color: Color(0xFFC62828),
                            size: 28,
                          ),
                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              request.patientName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              request.bloodGroup,
                              style: const TextStyle(
                                color: Color(0xFFC62828),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 25),

                      _requestDetail(
                        Icons.water_drop,
                        'Units Required',
                        request.units,
                      ),

                      _requestDetail(
                        Icons.local_hospital,
                        'Hospital',
                        request.hospital,
                      ),

                      _requestDetail(Icons.location_on, 'City', request.city),

                      _requestDetail(
                        Icons.priority_high,
                        'Urgency',
                        request.urgency,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _requestDetail(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFC62828), size: 21),

          const SizedBox(width: 10),

          Text(
            '$title: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),

          Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/donor.dart';
import '../widgets/donor_card.dart';
import '../services/donor_service.dart';
import 'donor_detail_screen.dart';
import 'donor_registration_screen.dart';

class DonorListScreen extends StatelessWidget {
  const DonorListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DonorService donorService = DonorService();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text(
          'Blood Donors List',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
      ),

      body: Column(
        children: [
          const SizedBox(height: 15),

          const Text(
            'Available Donors',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8E1717),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: StreamBuilder<List<Donor>>(
              stream: donorService.getDonors(),

              builder: (context, snapshot) {
                // Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFFC62828)),
                  );
                }

                // Error
                if (snapshot.hasError) {
                  return const Center(child: Text('Error loading donors'));
                }

                final donors = snapshot.data ?? [];

                // No donors
                if (donors.isEmpty) {
                  return const Center(
                    child: Text(
                      'No donors registered yet.',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  );
                }

                // Display donors
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: donors.length,

                  itemBuilder: (context, index) {
                    final donor = donors[index];

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DonorDetailScreen(donor: donor),
                          ),
                        );
                      },

                      child: DonorCard(
                        name: donor.name,
                        bloodGroup: donor.bloodGroup,
                        location: donor.location,
                        availability: donor.availability,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // Register donor button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const DonorRegistrationScreen(),
            ),
          );
        },
        backgroundColor: const Color(0xFFC62828),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

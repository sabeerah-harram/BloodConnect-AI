import 'package:flutter/material.dart';

import '../models/donor.dart';

class DonorDetailScreen extends StatelessWidget {
  final Donor donor;

  const DonorDetailScreen({super.key, required this.donor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text(
          'Donor Details',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Card(
          color: Colors.white,
          elevation: 3,

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Center(
                  child: Icon(Icons.person, size: 80, color: Color(0xFFC62828)),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    donor.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8E1717),
                    ),
                  ),
                ),

                const Divider(height: 30),

                Text('Blood Group: ${donor.bloodGroup}'),
                const SizedBox(height: 15),

                Text('Location: ${donor.location}'),
                const SizedBox(height: 15),

                Text('Phone: ${donor.phone}'),
                const SizedBox(height: 15),

                Text('Availability: ${donor.availability}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

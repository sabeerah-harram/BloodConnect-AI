import 'package:flutter/material.dart';

import '../widgets/donor_card.dart';

class DonorListScreen extends StatefulWidget {
  const DonorListScreen({super.key});

  @override
  State<DonorListScreen> createState() => _DonorListScreenState();
}

class _DonorListScreenState extends State<DonorListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      // AppBar
      appBar: AppBar(
        title: const Text(
          'Blood Donors List',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),

      // Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Simple image
           
            Image.asset(
              'assets/images/donors.png',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            // Heading
            const Text(
              'Available Donors',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8E1717),
              ),
            ),

            const SizedBox(height: 15),

            // Donor cards
            const DonorCard(
              name: 'Ali Khan',
              bloodGroup: 'O+',
              location: 'Abbottabad',
              availability: 'Available',
            ),

            const DonorCard(
              name: 'Ahmed Raza',
              bloodGroup: 'A+',
              location: 'Islamabad',
              availability: 'Available',
            ),

            const DonorCard(
              name: 'Sara Ahmed',
              bloodGroup: 'B+',
              location: 'Haripur',
              availability: 'Not Available',
            ),

            const DonorCard(
              name: 'Fatima Noor',
              bloodGroup: 'AB+',
              location: 'Mansehra',
              availability: 'Available',
            ),
          ],
        ),
      ),
    );
  }
}

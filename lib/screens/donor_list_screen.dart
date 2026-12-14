import 'package:flutter/material.dart';

import '../models/donor.dart';
import '../widgets/donor_card.dart';
import '../services/donor_service.dart';
import 'donor_detail_screen.dart';
import 'donor_registration_screen.dart';

class DonorListScreen extends StatefulWidget {
  const DonorListScreen({super.key});

  @override
  State<DonorListScreen> createState() => _DonorListScreenState();
}

class _DonorListScreenState extends State<DonorListScreen> {
  final DonorService donorService = DonorService();

  final TextEditingController searchController = TextEditingController();

  String searchText = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

          const SizedBox(height: 15),

          // Search field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),

            child: TextField(
              controller: searchController,

              decoration: InputDecoration(
                hintText: 'Search by name, blood group or city',
                prefixIcon: const Icon(Icons.search, color: Color(0xFFC62828)),

                suffixIcon: searchText.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();

                          setState(() {
                            searchText = '';
                          });
                        },
                      )
                    : null,

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFC62828),
                    width: 2,
                  ),
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase().trim();
                });
              },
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
                  return Center(
                    child: Text(
                      'Error loading donors: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                  );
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

                // Filter donors
                final filteredDonors = donors.where((donor) {
                  return donor.name.toLowerCase().contains(searchText) ||
                      donor.bloodGroup.toLowerCase().contains(searchText) ||
                      donor.location.toLowerCase().contains(searchText);
                }).toList();

                // No search results
                if (filteredDonors.isEmpty) {
                  return const Center(
                    child: Text(
                      'No matching donors found.',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  );
                }

                // Display filtered donors
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filteredDonors.length,

                  itemBuilder: (context, index) {
                    final donor = filteredDonors[index];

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

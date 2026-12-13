import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../widgets/donor_card.dart';

// 1. DONOR MODEL WITH FIRESTORE MAPPING

class Donor {
  final String? id;
  final String name;
  final String bloodGroup;
  final String location;
  final String phone;
  final String availability;

  Donor({
    this.id,
    required this.name,
    required this.bloodGroup,
    required this.location,
    required this.phone,
    required this.availability,
  });

  // Convert donor object into a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'bloodGroup': bloodGroup,
      'location': location,
      'phone': phone,
      'availability': availability,
    };
  }

  // Convert Firestore data into a donor object
  factory Donor.fromMap(Map<String, dynamic> map, String documentId) {
    return Donor(
      id: documentId,
      name: map['name'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      location: map['location'] ?? '',
      phone: map['phone'] ?? '',
      availability: map['availability'] ?? '',
    );
  }
}

// 2. DONOR LIST SCREEN

class DonorListScreen extends StatefulWidget {
  const DonorListScreen({super.key});

  @override
  State<DonorListScreen> createState() => _DonorListScreenState();
}

class _DonorListScreenState extends State<DonorListScreen> {
  final CollectionReference<Map<String, dynamic>> donorCollection =
      FirebaseFirestore.instance.collection('donors');

  final TextEditingController searchController = TextEditingController();

  String searchText = '';

  // 3. ADD DONOR TO FIRESTORE

  Future<void> addDonor() async {
    final Donor? newDonor = await Navigator.push<Donor>(
      context,
      MaterialPageRoute(builder: (context) => const DonorFormScreen()),
    );

    if (newDonor != null) {
      try {
        await donorCollection.add(newDonor.toMap());

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Donor added successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not save donor. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // 4. OPEN DONOR DETAILS

  Future<void> openDetails(Donor donor) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DonorDetailScreen(donor: donor)),
    );

    if (!mounted) return;

    if (result == 'deleted') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Donor deleted successfully!'),
          backgroundColor: Colors.red,
        ),
      );
    } else if (result == 'updated') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Donor updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      // APP BAR
      appBar: AppBar(
        title: const Text(
          'Blood Donors List',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),

      // DRAWER
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFC62828)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bloodtype, size: 55, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'BloodConnect AI',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Donor List'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Add Donor'),
              onTap: () {
                Navigator.pop(context);
                addDonor();
              },
            ),
          ],
        ),
      ),

      // DONOR LIST AND SEARCH
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Image.asset(
              'assets/images/donors.png',
              width: double.infinity,
              height: 130,
              fit: BoxFit.cover,
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Available Donors',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8E1717),
              ),
            ),
          ),

          // SEARCH BOX
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search by name, blood group or location',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      searchText = '';
                    });
                  },
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase().trim();
                });
              },
            ),
          ),

          // FIRESTORE READ
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: donorCollection.snapshots(),

              builder: (context, snapshot) {
                // LOADING
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFFC62828)),
                  );
                }

                // ERROR
                if (snapshot.hasError) {
                  return const Center(
                    child: Text(
                      'Something went wrong while loading donors.',
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                // CONVERT FIRESTORE DATA INTO DONOR OBJECTS
                final donors = snapshot.data!.docs
                    .map((doc) {
                      return Donor.fromMap(doc.data(), doc.id);
                    })
                    .where((donor) {
                      return donor.name.toLowerCase().contains(searchText) ||
                          donor.bloodGroup.toLowerCase().contains(searchText) ||
                          donor.location.toLowerCase().contains(searchText);
                    })
                    .toList();

                // EMPTY LIST
                if (donors.isEmpty) {
                  return Center(
                    child: Text(
                      searchText.isEmpty
                          ? 'No donors found. Add your first donor!'
                          : 'No matching donors found.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  );
                }

                // DISPLAY DONORS
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: donors.length,
                  itemBuilder: (context, index) {
                    final donor = donors[index];

                    return DonorCard(
                      name: donor.name,
                      bloodGroup: donor.bloodGroup,
                      location: donor.location,
                      availability: donor.availability,
                      onTap: () {
                        openDetails(donor);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // ADD DONOR BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
        onPressed: addDonor,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// 5. DONOR DETAIL SCREEN

class DonorDetailScreen extends StatelessWidget {
  final Donor donor;

  const DonorDetailScreen({super.key, required this.donor});

  Future<void> deleteDonor(BuildContext context) async {
    try {
      await FirebaseFirestore.instance
          .collection('donors')
          .doc(donor.id)
          .delete();

      if (!context.mounted) return;

      Navigator.pop(context, 'deleted');
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not delete donor. Please try again.'),
        ),
      );
    }
  }

  Future<void> editDonor(BuildContext context) async {
    final Donor? updatedDonor = await Navigator.push<Donor>(
      context,
      MaterialPageRoute(builder: (context) => DonorFormScreen(donor: donor)),
    );

    if (updatedDonor != null) {
      try {
        await FirebaseFirestore.instance
            .collection('donors')
            .doc(donor.id)
            .update(updatedDonor.toMap());

        if (!context.mounted) return;

        Navigator.pop(context, 'updated');
      } catch (e) {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not update donor. Please try again.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: const Text('Donor Details'),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: Colors.white,
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.bloodtype, size: 85, color: Color(0xFFC62828)),

                const SizedBox(height: 20),

                Text(
                  donor.name,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Divider(height: 30),

                detailRow('Blood Group', donor.bloodGroup),
                detailRow('Location', donor.location),
                detailRow('Phone', donor.phone),
                detailRow('Availability', donor.availability),

                const SizedBox(height: 25),

                // EDIT BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Donor'),
                    onPressed: () => editDonor(context),
                  ),
                ),

                const SizedBox(height: 10),

                // DELETE BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC62828),
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.delete),
                    label: const Text('Delete Donor'),
                    onPressed: () => deleteDonor(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Flexible(child: Text(value)),
        ],
      ),
    );
  }
}

// 6. ADD AND EDIT DONOR FORM

class DonorFormScreen extends StatefulWidget {
  final Donor? donor;

  const DonorFormScreen({super.key, this.donor});

  @override
  State<DonorFormScreen> createState() => _DonorFormScreenState();
}

class _DonorFormScreenState extends State<DonorFormScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();

  String bloodGroup = 'O+';
  String availability = 'Available';

  bool get isEditing => widget.donor != null;

  @override
  void initState() {
    super.initState();

    if (isEditing) {
      nameController.text = widget.donor!.name;
      phoneController.text = widget.donor!.phone;
      locationController.text = widget.donor!.location;
      bloodGroup = widget.donor!.bloodGroup;
      availability = widget.donor!.availability;
    }
  }

  // SAVE OR UPDATE DONOR
  void saveDonor() {
    if (formKey.currentState!.validate()) {
      final donor = Donor(
        id: widget.donor?.id,
        name: nameController.text.trim(),
        bloodGroup: bloodGroup,
        location: locationController.text.trim(),
        phone: phoneController.text.trim(),
        availability: availability,
      );

      Navigator.pop(context, donor);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      appBar: AppBar(
        title: Text(isEditing ? 'Edit Donor' : 'Add New Donor'),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // NAME
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Donor Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter donor name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // PHONE
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter phone number';
                  }

                  if (!RegExp(r'^03[0-9]{9}$').hasMatch(value.trim())) {
                    return 'Enter a valid 11-digit Pakistani number';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              // LOCATION
              TextFormField(
                controller: locationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // BLOOD GROUP
              DropdownButtonFormField<String>(
                initialValue: bloodGroup,
                decoration: const InputDecoration(
                  labelText: 'Blood Group',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.bloodtype),
                ),
                items: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'].map((
                  group,
                ) {
                  return DropdownMenuItem(value: group, child: Text(group));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      bloodGroup = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 18),

              // AVAILABILITY
              DropdownButtonFormField<String>(
                initialValue: availability,
                decoration: const InputDecoration(
                  labelText: 'Availability',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Available',
                    child: Text('Available'),
                  ),
                  DropdownMenuItem(
                    value: 'Not Available',
                    child: Text('Not Available'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      availability = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 25),

              // SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: saveDonor,
                  icon: const Icon(Icons.save),
                  label: Text(
                    isEditing ? 'Update Donor' : 'Save Donor',
                    style: const TextStyle(fontSize: 17),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC62828),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/donor.dart';

class DonorService {
  final CollectionReference donors = FirebaseFirestore.instance.collection(
    'donors',
  );

  // Save donor in Firebase
  Future<void> addDonor(Donor donor, String uid) async {
    await donors.doc(uid).set({
      'uid': uid,
      'name': donor.name,
      'bloodGroup': donor.bloodGroup,
      'location': donor.location,
      'phone': donor.phone,
      'availability': donor.availability,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Get donors from Firebase
  Stream<List<Donor>> getDonors() {
    return donors.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return Donor(
          name: data['name'] ?? '',
          bloodGroup: data['bloodGroup'] ?? '',
          location: data['location'] ?? '',
          phone: data['phone'] ?? '',
          availability: data['availability'] ?? '',
        );
      }).toList();
    });
  }
}

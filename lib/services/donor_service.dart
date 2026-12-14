import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/donor.dart';

class DonorService {
  final CollectionReference<Map<String, dynamic>> donors = FirebaseFirestore
      .instance
      .collection('donors');

  // CREATE: Add a new donor
  Future<void> addDonor(Donor donor, String uid) async {
    await donors.add({
      ...donor.toMap(),
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ: Get all donors
  Stream<List<Donor>> getDonors() {
    return donors.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Donor.fromMap(doc.data(), id: doc.id);
      }).toList();
    });
  }

  // UPDATE: Edit donor information
  Future<void> updateDonor(String id, Donor donor) async {
    await donors.doc(id).update(donor.toMap());
  }

  // DELETE: Remove a donor
  Future<void> deleteDonor(String id) async {
    await donors.doc(id).delete();
  }
}

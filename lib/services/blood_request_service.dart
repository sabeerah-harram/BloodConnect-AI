import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/blood_request.dart';

class BloodRequestService {
  final CollectionReference requests = FirebaseFirestore.instance.collection(
    'blood_requests',
  );

  // Save blood request in Firebase
  Future<void> addRequest(BloodRequest request, String uid) async {
    await requests.add({
      'uid': uid,
      'patientName': request.patientName,
      'bloodGroup': request.bloodGroup,
      'units': request.units,
      'hospital': request.hospital,
      'city': request.city,
      'urgency': request.urgency,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Get blood requests from Firebase
  Stream<List<BloodRequest>> getRequests() {
    return requests.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return BloodRequest(
          patientName: data['patientName'] ?? '',
          bloodGroup: data['bloodGroup'] ?? '',
          units: data['units'] ?? '',
          hospital: data['hospital'] ?? '',
          city: data['city'] ?? '',
          urgency: data['urgency'] ?? '',
        );
      }).toList();
    });
  }
}

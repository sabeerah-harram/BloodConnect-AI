import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/blood_request.dart';

class BloodRequestService {
  final CollectionReference<Map<String, dynamic>> requests = FirebaseFirestore
      .instance
      .collection('blood_requests');

  // CREATE: Add new blood request
  Future<void> addRequest(BloodRequest request, String uid) async {
    await requests.add({
      ...request.toMap(),
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // READ: Get all blood requests
  Stream<List<BloodRequest>> getRequests() {
    return requests.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BloodRequest.fromMap(doc.data(), id: doc.id);
      }).toList();
    });
  }

  // UPDATE: Update existing blood request
  Future<void> updateRequest(
    BloodRequest existingRequest,
    BloodRequest updatedRequest,
  ) async {
    if (existingRequest.id == null) {
      throw Exception('Request ID not found');
    }

    await requests.doc(existingRequest.id).update(updatedRequest.toMap());
  }

  // DELETE: Delete blood request
  Future<void> deleteRequest(BloodRequest request) async {
    if (request.id == null) {
      throw Exception('Request ID not found');
    }

    await requests.doc(request.id).delete();
  }
}

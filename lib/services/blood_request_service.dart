import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/blood_request.dart';

class BloodRequestService {
  final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('blood_requests');

  // CREATE: Save a blood request
  Future<void> addRequest(BloodRequest request) async {
    final docRef = await _collection.add(request.toMap());

    // Assign Firestore document ID
    request.id = docRef.id;
  }

  // READ: Get all blood requests
  Stream<List<BloodRequest>> getRequests() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BloodRequest.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  // UPDATE: Edit a blood request
  Future<void> updateRequest(BloodRequest request) async {
    if (request.id == null || request.id!.isEmpty) {
      throw Exception('Request ID is missing');
    }

    await _collection.doc(request.id!).update(request.toMap());
  }

  // DELETE: Remove a blood request
  Future<void> deleteRequest(String id) async {
    await _collection.doc(id).delete();
  }
}
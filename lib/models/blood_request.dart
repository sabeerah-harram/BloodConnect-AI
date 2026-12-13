
class BloodRequest {
  String? id;
  String patientName;
  String bloodGroup;
  int units;
  String hospital;
  String city;
  String urgency;

  BloodRequest({
    this.id,
    required this.patientName,
    required this.bloodGroup,
    required this.units,
    required this.hospital,
    required this.city,
    required this.urgency,
  });

  // Convert object into Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'patientName': patientName,
      'bloodGroup': bloodGroup,
      'units': units,
      'hospital': hospital,
      'city': city,
      'urgency': urgency,
    };
  }

  // Convert Firestore data into object
  factory BloodRequest.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return BloodRequest(
      id: documentId,
      patientName: map['patientName'].toString(),
      bloodGroup: map['bloodGroup'].toString(),
      units: (map['units'] as num).toInt(),
      hospital: map['hospital'].toString(),
      city: map['city'].toString(),
      urgency: map['urgency'].toString(),
    );
  }
}

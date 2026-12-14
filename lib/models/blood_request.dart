class BloodRequest {
  String? id;
  String patientName;
  String bloodGroup;
  String units;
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

  // Convert BloodRequest object into Map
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

  // Convert Firestore Map into BloodRequest object
  factory BloodRequest.fromMap(Map<String, dynamic> map, {String? id}) {
    return BloodRequest(
      id: id,
      patientName: map['patientName']?.toString() ?? '',
      bloodGroup: map['bloodGroup']?.toString() ?? '',
      units: map['units']?.toString() ?? '',
      hospital: map['hospital']?.toString() ?? '',
      city: map['city']?.toString() ?? '',
      urgency: map['urgency']?.toString() ?? '',
    );
  }
}

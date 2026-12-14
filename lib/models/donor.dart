class Donor {
  String? id;
  String name;
  String bloodGroup;
  String location;
  String phone;
  String availability;

  Donor({
    this.id,
    required this.name,
    required this.bloodGroup,
    required this.location,
    required this.phone,
    required this.availability,
  });

  // Convert Donor object into a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'bloodGroup': bloodGroup,
      'location': location,
      'phone': phone,
      'availability': availability,
    };
  }

  // Convert Firestore Map into a Donor object
  factory Donor.fromMap(Map<String, dynamic> map, {String? id}) {
    return Donor(
      id: id,
      name: map['name'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      location: map['location'] ?? '',
      phone: map['phone'] ?? '',
      availability: map['availability'] ?? '',
    );
  }
}

class Donor {
  String name;
  String bloodGroup;
  String location;
  String phone;
  String availability;

  Donor({
    required this.name,
    required this.bloodGroup,
    required this.location,
    required this.phone,
    required this.availability,
  });
}

// List of 5 dummy donors
List<Donor> donorList = [
  Donor(
    name: 'Ali Khan',
    bloodGroup: 'O+',
    location: 'Abbottabad',
    phone: '03001234567',
    availability: 'Available',
  ),

  Donor(
    name: 'Ahmed Raza',
    bloodGroup: 'A+',
    location: 'Islamabad',
    phone: '03111234567',
    availability: 'Available',
  ),

  Donor(
    name: 'Sara Ahmed',
    bloodGroup: 'B+',
    location: 'Haripur',
    phone: '03221234567',
    availability: 'Not Available',
  ),

  Donor(
    name: 'Usman Ali',
    bloodGroup: 'AB+',
    location: 'Abbottabad',
    phone: '03331234567',
    availability: 'Available',
  ),

  Donor(
    name: 'Ayesha Noor',
    bloodGroup: 'O-',
    location: 'Mansehra',
    phone: '03441234567',
    availability: 'Available',
  ),
];

import 'dart:io';

class NewUser {
  String phoneNumber;
  String fullName;
  String email;
  int city;
  File? avater;
  String? location;
  NewUser({
    required this.fullName,
    required this.city,
    required this.phoneNumber,
    required this.email,
    this.location,
    this.avater,
  });
  factory NewUser.fromJson(Map<String, dynamic> json) {
    return NewUser(
      fullName: json['name'],
      city: json['city_id'],
      phoneNumber: json['phone'],
      email: json['email'],
      avater: json['avater'],
      location: json['location']
    );
  }
  toJson() {
    return{
    'name':fullName,
    'city_id':city,
    'phone':phoneNumber,
    'email':email,
    'avater':avater,
    // 'location':location
    };

  }
}

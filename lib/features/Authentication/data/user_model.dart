class UserModel {
  final String name;
  final String phoneNumber;
  final String email;
  final String password;
  final String userType;
  final String profileImage;
  final double latitude;
  final double longitude;
  final String address;

  UserModel({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.userType,
    required this.profileImage,
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'email': email,
      'password': password,
      'userType': userType,
      'profileImage': profileImage,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'],
      phoneNumber: map['phoneNumber'],
      email: map['email'],
      password: map['password'],
      userType: map['userType'],
      profileImage: map['profileImage'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      address: map['address'],
    );
  }
}

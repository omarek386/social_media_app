class UserEntity {
  final String name;
  final String phoneNumber;
  final String email;
  final String password;
  final String userType;
  final String profileImage;
  final double latitude;
  final double longitude;
  final String address;

  const UserEntity({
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

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserEntity &&
        other.name == name &&
        other.phoneNumber == phoneNumber &&
        other.email == email &&
        other.password == password &&
        other.userType == userType &&
        other.profileImage == profileImage &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.address == address;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        phoneNumber.hashCode ^
        email.hashCode ^
        password.hashCode ^
        userType.hashCode ^
        profileImage.hashCode ^
        latitude.hashCode ^
        longitude.hashCode ^
        address.hashCode;
  }

  @override
  String toString() {
    return 'UserEntity(name: $name, phoneNumber: $phoneNumber, email: $email, userType: $userType, profileImage: $profileImage, latitude: $latitude, longitude: $longitude, address: $address)';
  }
}

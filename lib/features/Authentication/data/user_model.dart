import '../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.name,
    required super.phoneNumber,
    required super.email,
    required super.password,
    required super.userType,
    required super.profileImage,
    required super.latitude,
    required super.longitude,
    required super.address,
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

  factory UserModel.fromMap(map) {
    return UserModel(
      name: map['name'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      userType: map['userType'] ?? '',
      profileImage: map['profileImage'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      address: map['address'] ?? '',
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      name: entity.name,
      phoneNumber: entity.phoneNumber,
      email: entity.email,
      password: entity.password,
      userType: entity.userType,
      profileImage: entity.profileImage,
      latitude: entity.latitude,
      longitude: entity.longitude,
      address: entity.address,
    );
  }
}

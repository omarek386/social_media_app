class UserModel {
  final String name;
  final String phoneNumber;
  final String email;
  final String password;
  final String userType;
  final String profileImage;

  UserModel({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.userType,
    required this.profileImage,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'email': email,
      'password': password,
      'userType': userType,
      'profileImage': profileImage,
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
    );
  }
}

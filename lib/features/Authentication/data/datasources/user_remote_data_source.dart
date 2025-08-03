import 'package:cloud_firestore/cloud_firestore.dart';
import '../user_model.dart';

abstract class UserRemoteDataSource {
  Future<void> saveUser(UserModel user);
  Future<UserModel> getUser(String email);
  Future<bool> checkIfEmailExists(String email);
  Future<void> updateUser(String userId, UserModel user);
  Future<String> getUserDocumentId(String email);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final CollectionReference<Map<String, dynamic>> usersCollection;

  UserRemoteDataSourceImpl({required this.usersCollection});

  @override
  Future<void> saveUser(UserModel user) async {
    await usersCollection.add(user.toMap());
  }

  @override
  Future<UserModel> getUser(String email) async {
    final QuerySnapshot<Map<String, dynamic>> snapshot =
        await usersCollection.where('email', isEqualTo: email).get();

    if (snapshot.docs.isNotEmpty) {
      return UserModel.fromMap(snapshot.docs.first.data());
    }

    throw Exception('User not found');
  }

  @override
  Future<bool> checkIfEmailExists(String email) async {
    final QuerySnapshot<Map<String, dynamic>> snapshot =
        await usersCollection.where('email', isEqualTo: email).get();

    return snapshot.docs.isNotEmpty;
  }

  @override
  Future<void> updateUser(String userId, UserModel user) async {
    await usersCollection.doc(userId).update(user.toMap());
  }

  @override
  Future<String> getUserDocumentId(String email) async {
    final QuerySnapshot<Map<String, dynamic>> snapshot =
        await usersCollection.where('email', isEqualTo: email).get();

    if (snapshot.docs.isNotEmpty) {
      return snapshot.docs.first.id;
    }

    throw Exception('User not found');
  }
}

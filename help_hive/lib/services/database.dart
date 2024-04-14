import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {

  final String uid;
  DatabaseService({required this.uid});

  final CollectionReference users = FirebaseFirestore.instance.collection('user_data');

  Future updateUserData(String email, String name, String account_type) async {
    try {
      return await users.doc(uid).set({
        'email': email,
        'name': name,
        'account_type': account_type,
      });
    } catch (e) {
      print('Failed to update user data: $e');
      rethrow;
    }
  }

  Future<DocumentSnapshot> getUserData() async {
    try {
      return await users.doc(uid).get();
    } catch (e) {
      print('Failed to get user data: $e');
      rethrow;
    }
  }
}
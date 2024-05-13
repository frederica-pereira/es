import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/user_data.dart';
import 'database.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  static User? user = null;

  Future<void> signIn({
    required String email,
    required String password
  }) async {
    try {
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      user = userCredential.user;
    } catch (e) {
      print(e);
    }
  }

  Future<void> createUser({
    required String email,
    required String password,
    required String name,
    required bool isVolunteer,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password
      );
      user = _auth.currentUser;

      await DatabaseService(uid: user!.uid).updateUserData(email, name, isVolunteer ? 'volunteer' : 'organization');
    } on FirebaseAuthException {
      throw Exception('Email is invalid');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    user = null;
  }

  Future<UserData> loadUserData() async {
    DocumentSnapshot<Object?> snapshot = await DatabaseService(uid: AuthService().currentUser!.uid).getUserData();
    Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
    return UserData(
      email: data['email'] as String,
      name: data['name'] as String,
      account_type: data['account_type'] as String,
      uid: AuthService().currentUser!.uid,
    );
  }

  Future<void> deleteUser() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await DatabaseService(uid: user.uid).deleteUserData();
        await user.delete();
        await deleteOrganizationData(user.uid);
      } else {
        print('No user is currently authenticated.');
      }
    } on FirebaseAuthException catch (e) {
      print('Failed to delete user: ${e.code} - ${e.message}');
    } catch (e) {
      print('An unexpected error occurred: $e');
    }
  }

  Future<void> deleteOrganizationData(uid) async {
    CollectionReference opportunities = FirebaseFirestore.instance.collection('opportunities');
    CollectionReference applications = FirebaseFirestore.instance.collection('applications');

    Query activitiesQuery = opportunities.where('org_id', isEqualTo: uid);

    QuerySnapshot activitiesSnapshot = await activitiesQuery.get();

    for (DocumentSnapshot doc in activitiesSnapshot.docs) {
      Query applicationsQuery = applications.where('op_id', isEqualTo: "/opportunities/" + doc.id);
      QuerySnapshot applicationsSnapshot = await applicationsQuery.get();
      for (DocumentSnapshot doc in applicationsSnapshot.docs) {
        await doc.reference.delete();
      }
      await doc.reference.delete();
    }


  }



}
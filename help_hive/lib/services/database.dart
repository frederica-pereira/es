import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/opportunity_data.dart';
import '../model/application_data.dart';

class DatabaseService {
  final String uid;
  DatabaseService({required this.uid});

  final CollectionReference users = FirebaseFirestore.instance.collection('user_data');
  final CollectionReference applications = FirebaseFirestore.instance.collection('applications');
  final CollectionReference opportunities = FirebaseFirestore.instance.collection('opportunities');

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

  Future updateApplications(String u_id, String op_id, String name, int age, String skills, String motivation, {bool accepted = false}) async {
    try {
      return await applications.add({
        'u_id': u_id,
        'op_id': '/opportunities/' + op_id,
        'name': name,
        'age': age,
        'skills': skills,
        'motivation': motivation,
        'accepted': accepted,
      });
    } catch (e) {
      print('Failed to update applications: $e');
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

  Future<List<OpportunityData>> getOpportunitiesData() async {
    try {
      QuerySnapshot querySnapshot = await opportunities.get();
      return querySnapshot.docs.map((doc) {
        return OpportunityData(
          op_id: doc.id,
          title: doc['title'],
          org_id: doc['org_id'],
          description: doc['description'],
          startDate: (doc['dateStartTime'] as Timestamp).toDate(),
          endDate: (doc['dateEndTime'] as Timestamp).toDate(),
          location: doc['location'],
        );
      }).toList();
    } catch (e) {
      print('Failed to get opportunities data: $e');
      rethrow;
    }
  }

  Future<void> deleteUserData() async {
    return FirebaseFirestore.instance.collection('user_data').doc(uid).delete();
  }

  Future<List<ApplicationData>> getApplicationData() async {
    try {
      QuerySnapshot querySnapshot = await applications.get();
      return querySnapshot.docs.map((doc) {
        return ApplicationData(
          ap_id: doc.id,
          u_id: doc['u_id'],
          op_id: doc['op_id'],
          accepted: doc['accepted'],
          age: doc['age'],
          motivation: doc['motivation'],
          name: doc['name'],
          skills: doc['skills'],
        );
      }).toList();
    } catch (e) {
      print('Failed to get opportunities data: $e');
      rethrow;
    }
  }

  Future<List<ApplicationData>> getApplicationDataForUser(String userId) async {
    QuerySnapshot snapshot = await applications.where('u_id', isEqualTo: userId).get();
    return snapshot.docs.map((doc) {
      return ApplicationData(
        ap_id: doc.id,
        u_id: doc['u_id'],
        op_id: doc['op_id'],
        accepted: doc['accepted'],
        age: doc['age'],
        motivation: doc['motivation'],
        name: doc['name'],
        skills: doc['skills'],
      );
    }).toList();
  }

  Future<String> getOpportunityTitle(String opId) async {
    try {
      DocumentSnapshot doc = await opportunities.doc(opId).get();
      if (doc.exists) {
        return doc['title'];
      } else {
        throw Exception('Opportunity not found');
      }
    } catch (e) {
      print('Failed to get opportunity title: $e');
      rethrow;
    }
  }


  Future<void> updateApplicationStatus(String ap_id, bool accepted) async {
    try {
      await applications.doc(ap_id).update({
        'accepted': accepted,
      });
    } catch (e) {
      print('Failed to update application status: $e');
      rethrow;
    }
  }
}
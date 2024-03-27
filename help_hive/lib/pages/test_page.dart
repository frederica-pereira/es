import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth.dart';

class TestPage extends StatelessWidget {
  TestPage({super.key});
  final User? user = Auth().currentUser;

  Future<void> signOut() async {
    await Auth().signOut();
  }

  Widget _title() {
    return const Text("Hello again");
  }

  Widget _displayInfo(User user) {
    return Column(
        children: <Widget>[
          Text(user.email ?? "User email"),
          SizedBox(height: 10),
          Text('The user\' s uid: ${user.uid}'),
          SizedBox(height: 10),
          Text('The user\' s display name: ${user.displayName}'),
          SizedBox(height: 10),
          Text('The user\' s photo url: ${user.photoURL}'),
        ]
    );
  }

  Widget _signOutButton(){
    return ElevatedButton(
        onPressed: signOut,
        child: const Text("Sign out"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _title(),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _displayInfo(user!),
            _signOutButton()
          ],
        ),
      ),
    );
  }
}



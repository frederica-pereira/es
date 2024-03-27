import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import '../widgets/action_button.dart';
import '../services/auth.dart';
import '../widgets/drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _text(String text) {
    return Text(
        text,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: textColor,
        decoration: TextDecoration.none,
        fontFamily: 'Open Sans',
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: primaryColor),
      ),
      drawer: MenuDrawer(),
      body: Container(
        color: Colors.white,
        child: Center(
          child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(45, 20, 45, 20),
              reverse: true,
              child: Column(
                children: [
                  _text("Hello from here"),
                  SizedBox(height: 5),
                  _text(Auth().currentUser!.email ?? "User email"),
                  SizedBox(height: 5),
                  _text('Your user\' s uid is ${Auth().currentUser!.uid}'),
                  SizedBox(height: 20),
                  ActionButton(text: 'Sign Out', onPressed: Auth().signOut),
                ]
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import '../model/user_data.dart';
import '../widgets/action_button.dart';
import '../services/auth.dart';
import '../widgets/drawer.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<UserData>? _userDataFuture;

  @override
  void initState() {
    super.initState();
    _userDataFuture = AuthService().loadUserData();
  }

  Widget _text(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: textColor,
        decoration: TextDecoration.none,
        fontFamily: 'Open Sans',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: primaryColor),
      ),
      drawer: MenuDrawer(),
      body: Container(
        color: Colors.white,
        child: Center(
          child: Column(
            children: [
              FutureBuilder<UserData>(
                future: _userDataFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else {
                    UserData userData = snapshot.data!;
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(45, 20, 45, 20),
                      reverse: true,
                      child: Column(
                        children: [
                          _text("Hello from here"),
                          SizedBox(height: 5),
                          _text(userData.email),
                          SizedBox(height: 5),
                          _text('uid: ${userData.uid}'),
                          _text('name: ${userData.name}'),
                          _text('account_type: ${userData.account_type}'),
                          SizedBox(height: 20),
                        ],
                      ),
                    );
                  }
                },
              ),
              ActionButton(text: 'Sign Out', onPressed: AuthService().signOut),
            ],
          ),
        ),
      ),
    );
  }
}
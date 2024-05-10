import 'package:flutter/material.dart';

import '../model/user_data.dart';
import '../pages/delete_user.dart';
import '../services/auth.dart';
import 'action_button.dart';

class MenuDrawer extends StatelessWidget {
  final UserData userData;

  MenuDrawer({Key? key, required this.userData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: ListView(
        // Important: Remove any padding from the ListView.
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child: Text("User: " + userData.getName()),
          ),
          ListTile(
            title: const Text('Delete Account'),
            onTap: () {
              if (userData.getAccountType() == 'volunteer') {
                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context) => DeleteUser(isVolunteer: true)
                    )
                );
              } else if (userData.getAccountType() == 'organization') {
                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context) => DeleteUser(isVolunteer: false)
                    )
                );
              }
            },
          ),
          ListTile(
            title: const Text('Item 2'),
            onTap: () {
              // Update the state of the app.
              // ...
            },
          ),
          ActionButton(text: 'Sign Out', onPressed: AuthService().signOut)
        ],
      ),
    );
  }
}

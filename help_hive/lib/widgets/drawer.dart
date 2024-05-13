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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Text('Drawer Header'),
                ),
                ListTile(
                  title: const Text('Item 1'),
                  onTap: () {
                    // Update the state of the app.
                    // ...
                  },
                ),
                ListTile(
                  title: const Text('Item 2'),
                  onTap: () {
                    // Update the state of the app.
                    // ...
                  },
                ),
              ],
            ),
          ),
          Container(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  ActionButton(
                      text: 'Sign Out',
                      onPressed: AuthService().signOut
                  ),
                  SizedBox(height: 20)
                ],
              )
          )

        ],
      ),
    );
  }
}

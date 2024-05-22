import 'package:flutter/material.dart';

import '../model/user_data.dart';
import '../pages/delete_user.dart';
import '../pages/see_applications_vol.dart';
import '../services/auth.dart';
import 'action_button.dart';
import '../pages/see_applications_org.dart';

class MenuDrawer extends StatelessWidget {
  final UserData userData;

  MenuDrawer({Key? key, required this.userData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(height: 40),
                Container(
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Text(
                      'Welcome, ${userData.name}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    height: 120,
                  ),
                if (userData.getAccountType() == 'volunteer')
                  ListTile(
                    title: const Text('View Applications'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SeeApplicationsVolPage()),
                      );
                    },
                  ),
                if (userData.getAccountType() == 'organization')
                  ListTile(
                    title: const Text('View Applications'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SeeApplicationsOrgPage()),
                      );
                    },
                  ),
                ListTile(
                  title: const Text('Delete Account'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => DeleteUser(
                              isVolunteer: userData.getAccountType() == 'volunteer')
                      ),
                    );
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
                  onPressed: AuthService().signOut,
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
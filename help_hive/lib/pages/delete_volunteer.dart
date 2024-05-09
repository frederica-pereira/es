import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import 'package:help_hive/widgets/entry_field.dart';

import '../widgets/action_button.dart';

class DeleteVolunteer extends StatelessWidget {
  DeleteVolunteer({super.key});

  final TextEditingController nameTextEditController = TextEditingController();
  final TextEditingController emailTextEditController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: primaryColor),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Delete Volunteer Account',
              style: TextStyle(
                fontSize: 24,
              ),
            ),
            SizedBox(height: 20),
            EntryField("Name", nameTextEditController),
            SizedBox(height: 20),
            EntryField("Email", emailTextEditController),
            SizedBox(height: 70),
            ActionButton(
              text: 'Delete My Account',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

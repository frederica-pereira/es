import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import 'package:help_hive/services/auth.dart';
import 'package:help_hive/services/database.dart';
import 'package:help_hive/widgets/entry_field.dart';

import '../model/user_data.dart';
import '../widgets/action_button.dart';
import '../widgets/loading.dart';

class DeleteUser extends StatefulWidget {
  final bool isVolunteer;
  DeleteUser({required this.isVolunteer});

  @override
  State<DeleteUser> createState() => _DeleteUserState();
}

class _DeleteUserState extends State<DeleteUser> {
  bool loading = false;

  final TextEditingController _nameTextController = TextEditingController();
  final TextEditingController _emailTextController = TextEditingController();

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Success"),
        content: Text("Your account has been deleted successfully!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return loading ? Loading() : Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: primaryColor),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                widget.isVolunteer ? 'Delete Volunteer Account' : 'Delete Organization Account',
                style: TextStyle(
                  fontSize: 24,
                ),
              ),
              SizedBox(height: 20),
              EntryField(widget.isVolunteer ? "Name" : "Company Name", _nameTextController),
              SizedBox(height: 20),
              EntryField("Email", _emailTextController),
              SizedBox(height: 70),
              ActionButton(
                text: 'Delete My Account',
                onPressed: () async {
                  try {
                    if (_nameTextController.text.isEmpty || _emailTextController.text.isEmpty) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Empty Fields"),
                          content: Text("Please fill in all the fields."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }
                    setState(() {
                      loading = true;
                    });

                    UserData currentUserData = await AuthService().loadUserData();
                    if (_nameTextController.text != currentUserData.getName() || _emailTextController.text != currentUserData.getEmail()) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Incorrect Information"),
                          content: Text("The name or email you entered is incorrect."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    AuthService().deleteUser();
                    Navigator.pop(context);
                    _showSuccessDialog();
                  } catch (e) {
                    print(e);
                  } finally {
                    setState(() {
                      loading = false;
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

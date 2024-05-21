import 'package:flutter/material.dart';
import 'package:help_hive/services/database.dart';
import 'package:help_hive/widgets/action_button.dart';
import 'package:help_hive/widgets/entry_field.dart';
import '../model/user_data.dart';
import '../services/auth.dart';
import '../widgets/loading.dart';
import '../constants.dart';

class VolunteeringApplication extends StatefulWidget {
  final String op_id;
  VolunteeringApplication({super.key, required this.op_id});

  @override
  State<VolunteeringApplication> createState() => _VolunteeringApplicationState();
}

class _VolunteeringApplicationState extends State<VolunteeringApplication> {
  bool loading = false;

  // TextEditingController
  final TextEditingController _nameTextController = TextEditingController();
  final TextEditingController _ageTextController = TextEditingController();
  final TextEditingController _skillTextController = TextEditingController();
  final TextEditingController _motivationTextController = TextEditingController();

  Widget _text(String text, [TextAlign textAlign_ = TextAlign.center, double size = 20, FontWeight fw = FontWeight.normal, Color col_ = textColor]) {
    return Text(
      text,
      textAlign: textAlign_,
      style: TextStyle(
        fontSize: size,
        fontWeight: fw,
        color: col_,
        decoration: TextDecoration.none,
        fontFamily: 'Open Sans',
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Success"),
        content: Text("Application posted successfully!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
              Navigator.pop(context); // Close the application form
            },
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
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _text("Volunteer Opportunity Registration", TextAlign.left, 30, FontWeight.w600),
                EntryField("Name", _nameTextController),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Age',
                    labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  controller: _ageTextController,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _skillTextController,
                  decoration: InputDecoration(
                    labelText: 'Skills and Qualifications',
                    labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _motivationTextController,
                  decoration: InputDecoration(
                    labelText: 'Motivation for this project',
                    labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                ),
                SizedBox(height: 50),
                ActionButton(
                  text: "Submit",
                  onPressed: () async {
                    if (_nameTextController.text.isEmpty || _ageTextController.text.isEmpty || _skillTextController.text.isEmpty || _motivationTextController.text.isEmpty) {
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

                    try {
                      UserData userData = await getUserData();

                      await DatabaseService(uid: userData.uid).updateApplications(
                        userData.uid,
                        widget.op_id,
                        _nameTextController.text,
                        int.parse(_ageTextController.text),
                        _skillTextController.text,
                        _motivationTextController.text,
                      );

                      _showSuccessDialog();
                    } catch (e) {
                      print(e);
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Error"),
                          content: Text("An error occurred while submitting your application. Please try again later."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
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
      ),
    );
  }
}

Future<UserData> getUserData() async {
  return await AuthService().loadUserData();
}
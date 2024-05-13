import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import 'package:help_hive/services/auth.dart';
import '../model/user_data.dart';
import '../widgets/drawer.dart';
import '../widgets/action_button.dart';
import '../widgets/date_time_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PostOpportunitiesPage extends StatefulWidget {
  PostOpportunitiesPage({Key? key}) : super(key: key);

  @override
  _PostOpportunitiesPageState createState() => _PostOpportunitiesPageState();
}

class _PostOpportunitiesPageState extends State<PostOpportunitiesPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();
  final TextEditingController _descriptionController = TextEditingController();
  bool _submitted = false;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext buildContext) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: primaryColor),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.always,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _text("Volunteer Opportunity Registration", TextAlign.left, 30, FontWeight.w600),
                SizedBox(height: 20),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Name of the Activity',
                    labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
                    errorText: _submitted && (_nameController.text.isEmpty) ? 'Please enter the name of the activity' : null,
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _locationController,
                  decoration: InputDecoration(
                    labelText: 'Location of the Activity',
                    labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
                    errorText: _submitted && (_locationController.text.isEmpty) ? 'Please enter the location of the activity' : null,
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                // Using custom DateTimePicker
                Text(
                  "Start Date",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height:20),
                DateTimePicker(
                  initialDate: _startDate,
                  onChanged: (dateTime) {
                    setState(() {
                      _startDate = dateTime;
                    });
                  },
                ),
                SizedBox(height: 20),
                Text(
                  "End Date",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height:20),
                DateTimePicker(
                  initialDate: _endDate,
                  onChanged: (dateTime) {
                    setState(() {
                      _endDate = dateTime;
                    });
                  },
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
                    errorText: _submitted && (_descriptionController.text.isEmpty) ? 'Please enter the description of the activity' : null,
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                ),
                SizedBox(height: 20),
                ActionButton(
                  text: "Publish Activity",
                  onPressed: () async {
                    setState(() {
                      _submitted = true;
                    });
                    if (_nameController.text.isEmpty || _locationController.text.isEmpty || _descriptionController.text.isEmpty) {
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
                    if (_startDate.year != _endDate.year || _startDate.month != _endDate.month || _startDate.day != _endDate.day) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Invalid Date"),
                          content: Text("End date must be the same as start date."),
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

                    else if (_endDate.hour < _startDate.hour || (_endDate.hour == _startDate.hour && _endDate.minute <= _startDate.minute)) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Invalid Time"),
                          content: Text("End time must be after start time."),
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

                    try {
                      await _postOpportunity();
                      _showSuccessDialog();
                      _resetForm();
                      setState(() {
                        _submitted = false;
                      });
                    } catch (e) {
                      print('Error posting opportunity: $e');
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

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

  Future<void> _postOpportunity() async {
    UserData userData = await AuthService().loadUserData();
    await _firestore.collection('opportunities').add({
      'org_id': userData.getUid(),
      'dateEndTime': _endDate,
      'dateStartTime': _startDate,
      'title': _nameController.text,
      'description': _descriptionController.text,
      'location': _locationController.text,
    });
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Success"),
        content: Text("Activity posted successfully!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    _nameController.clear();
    _locationController.clear();
    _descriptionController.clear();
    setState(() {
      _startDate = DateTime.now();
      _endDate = DateTime.now();
      _submitted = false;
    });
  }

}


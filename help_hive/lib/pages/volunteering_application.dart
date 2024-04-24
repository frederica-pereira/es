import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:help_hive/services/database.dart';
import 'package:help_hive/widgets/action_button.dart';
import 'package:help_hive/widgets/entry_field.dart';
import '../widgets/loading.dart';

class VolunteeringApplication extends StatelessWidget {
  final String op_id;
  VolunteeringApplication({super.key, required String this.op_id});
  bool loading = false;

  // TextEditingController
  final TextEditingController _nameTextController = TextEditingController();
  int selectedAge = 25;
  final TextEditingController _skillTextController = TextEditingController();
  final TextEditingController _motivationTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return loading ? Loading() : Scaffold(
      appBar: AppBar(
        title: Text('Volunteering Application'),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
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
            padding: const EdgeInsets.fromLTRB(45, 20, 45, 20),
            reverse: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("op_id: " + op_id),
                Text("Volunteering Application Form"),
                EntryField("Name", _nameTextController),
                CupertinoPicker(
                  onSelectedItemChanged: (int value) {
                    this.selectedAge = value;
                  },
                  itemExtent: 32.0,
                  children: List<Widget>.generate(83, (int index) {
                    return Text('${index + 18}');
                  }),
                ),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Email',
                    labelStyle: TextStyle(
                      color: Colors.black,
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                ActionButton(
                  text: "Submit",
                  onPressed: () async {
                    try {
                      await DatabaseService(uid: 'none').updateApplications(
                        op_id,
                        _nameTextController.text,
                        selectedAge,
                        _skillTextController.text,
                        _motivationTextController.text
                      );
                      Navigator.pop(context);
                    } catch (e) {
                      print(e);
                    } finally {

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

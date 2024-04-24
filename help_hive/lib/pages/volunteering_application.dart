import 'package:flutter/material.dart';
import 'package:help_hive/widgets/action_button.dart';
import '../widgets/loading.dart';

class VolunteeringApplication extends StatelessWidget {
  VolunteeringApplication({Key? key}) : super(key: key);
  bool loading = false;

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
                Text("volunteering application"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

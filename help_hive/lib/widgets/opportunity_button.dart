import 'package:flutter/material.dart';
import 'package:help_hive/pages/volunteering_application.dart';
import '../constants.dart';

class OpportunityButton extends StatelessWidget {
  final String text;

  OpportunityButton({this.text = "Apply Now", void Function()? onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 25,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkGreen,
          shadowColor: darkGreen,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.zero, // Remove internal padding
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => VolunteeringApplication()),
          );
        },
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
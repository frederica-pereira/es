import 'package:flutter/material.dart';
import '../constants.dart';

class OpportunityButton extends StatelessWidget {
  final String text;

  OpportunityButton({this.text = "Apply Now"});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 125,
      height: 35,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkGreen,
          shadowColor: darkGreen,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.zero, // Remove internal padding
        ),
        onPressed: () {
          // Add onPressed logic here
        },
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
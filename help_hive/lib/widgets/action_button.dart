import 'package:flutter/material.dart';
import '../constants.dart';

class ActionButton extends StatelessWidget {
  String text;
  void Function() onPressed;
  ActionButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shadowColor: primaryColor,
          elevation: 5,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8)
          ),
        ),
        onPressed: onPressed,
        child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )
        ),
      ),
    );
  }
}
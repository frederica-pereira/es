import 'package:flutter/material.dart';
import '../constants.dart';

class SelectionButton extends StatelessWidget {
  final String text;
  void Function() onPressed;
  bool isSelected;
  SelectionButton({required this.text, required this.onPressed, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 50, // specify the height here
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isSelected ? darkGreen : Colors.white70,
            side: BorderSide(color: isSelected ? Colors.black : lightGreen, width: 1),
            shadowColor: isSelected ? Colors.black : Colors.white,
            elevation: 5,
            padding: EdgeInsets.symmetric(vertical: 2),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5)
            ),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
              color: Colors.black,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
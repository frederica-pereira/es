import 'package:flutter/material.dart';
import '../constants.dart';

class SelectionButtons extends StatelessWidget {
  final String option1;
  final String option2;
  bool booleanVal;
  SelectionButtons({required this.option1, required this.option2, required this.booleanVal});

  void toggleBoolean() {
    booleanVal = !booleanVal;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              height: 50, // specify the height here
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: lightGreen,
                  side: BorderSide(color: Colors.black, width: 1),
                  shadowColor: primaryColor,
                  elevation: 5,
                  padding: EdgeInsets.symmetric(vertical: 2),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)
                  ),
                ),
                onPressed: booleanVal ? toggleBoolean : null,
                child: Text(
                  option1,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 50, // specify the height here
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: lightGreen,
                  side: BorderSide(color: Colors.black, width: 1),
                  elevation: 5,
                  padding: EdgeInsets.symmetric(vertical: 2),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)
                  ),
                ),
                onPressed: booleanVal ? null : toggleBoolean,
                child: Text(
                  option2,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
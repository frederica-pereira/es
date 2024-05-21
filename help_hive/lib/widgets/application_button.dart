import 'package:flutter/material.dart';
import '../constants.dart';

class ApplicationButton extends StatefulWidget {
  final String ap_id;
  final bool accepted;
  final String userType;

  ApplicationButton({
    required this.ap_id,
    required this.accepted,
    required this.userType,
  });

  @override
  _ApplicationButtonState createState() => _ApplicationButtonState();
}

class _ApplicationButtonState extends State<ApplicationButton> {
  late bool _isAccepted;

  @override
  void initState() {
    super.initState();
    _isAccepted = widget.accepted;
  }

  void _toggleAccepted() {
    setState(() {
      _isAccepted = !_isAccepted;
      // Here you would also update the accepted status in your backend or state management system
    });
  }

  @override
  Widget build(BuildContext context) {
    String buttonText;
    Color buttonColor;

    if (widget.userType == 'organization') {
      if (_isAccepted) {
        buttonText = "Accepted Application";
        buttonColor = Colors.grey;
      } else {
        buttonText = "Accept Application";
        buttonColor = primaryColor;
      }
    } else {
      if (_isAccepted) {
        buttonText = "Accepted Application";
        buttonColor = Colors.grey;
      } else {
        buttonText = "Pending Application";
        buttonColor = primaryColor;
      }
    }

    return SizedBox(
      width: 150,
      height: 35,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shadowColor: buttonColor,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: widget.userType == 'organization'
            ? _toggleAccepted
            : null, // Do nothing if the user is a volunteer
        child: Center(
          child: Text(
            buttonText,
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
import 'package:flutter/material.dart';
import '../constants.dart';
import '../model/user_data.dart';
import '../services/auth.dart';
import '../services/database.dart';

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
  late String _userId;
  late DatabaseService _databaseService;

  @override
  void initState() {
    super.initState();
    _isAccepted = widget.accepted;
    _getUserDataAndInitializeDatabaseService();
  }

  Future<void> _getUserDataAndInitializeDatabaseService() async {
    try {
      UserData userData = await AuthService().loadUserData();
      setState(() {
        _userId = userData.uid;
        _databaseService = DatabaseService(uid: _userId);
      });
    } catch (e) {
      print('Failed to load user data: $e');
    }
  }

  void _toggleAccepted() async{
    setState(() {
      _isAccepted = !_isAccepted;
    });

    try {
      await _databaseService.updateApplicationStatus(widget.ap_id, _isAccepted);
    } catch (e) {
      setState(() {
        _isAccepted = !_isAccepted;
      });
    }
  }
  Color getButtonColor() {
    return _isAccepted ? darkGreen : primaryColor;
  }

  @override
  Widget build(BuildContext context) {
    String buttonText;

    if (widget.userType == 'organization') {
      buttonText = _isAccepted ? "Accepted Application" : "Accept Application";
    } else {
      buttonText = _isAccepted ? "Accepted Application" : "Pending Application";
    }

    return SizedBox(
      width: 150,
      height: 35,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: getButtonColor(),
          shadowColor: getButtonColor(),
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: widget.userType == 'organization' ? _toggleAccepted : null,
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
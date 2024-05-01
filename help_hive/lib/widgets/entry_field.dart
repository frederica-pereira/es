import 'package:flutter/material.dart';

import '../constants.dart';

class EntryField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  EntryField(this.title, this.controller);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: title,
        labelStyle: TextStyle(
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}

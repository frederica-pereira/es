import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants.dart';
import 'opportunity_button.dart';

class OpportunityContainer extends StatelessWidget {
  final String op_id;
  final String title;
  final DateTime dateTimeStart;
  final DateTime dateTimeEnd;
  final String location;
  final String description;

  OpportunityContainer({
    required this.op_id,
    required this.title,
    required this.dateTimeStart,
    required this.dateTimeEnd,
    required this.location,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    DateFormat dateFormat = DateFormat('MMMM d, yyyy');
    DateFormat timeFormat = DateFormat('h:mm a');

    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      color: lightGreen,
      padding: EdgeInsets.all(10.0), // Add padding for content

      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              Text(
                '${dateFormat.format(dateTimeStart)} ${timeFormat.format(dateTimeStart)} - ${timeFormat.format(dateTimeEnd)}',
                style: TextStyle(
                  fontSize: 12,
                  color: textColor,
                ),
              ),
              Text(
                location,
                style: TextStyle(
                  fontSize: 12,
                  color: textColor,
                ),
              ),
              SizedBox(height: 20,),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: textColor,
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: OpportunityButton(op_id: op_id), // Add OpportunityButton widget
          ),
        ],
      ),
    );
  }
}

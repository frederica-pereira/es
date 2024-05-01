import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';

class DateTimePicker extends StatefulWidget {
  final DateTime initialDate;
  final Function(DateTime) onChanged;

  DateTimePicker({required this.initialDate, required this.onChanged});

  @override
  _DateTimePickerState createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late TextEditingController _dateController;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _selectedTime = TimeOfDay.fromDateTime(widget.initialDate);
    _dateController = TextEditingController(text: _selectedDate.toString().split(' ')[0]);
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController _timeController =
    TextEditingController(text: _selectedTime.format(context));

    Future<void> _selectTime(BuildContext context) async {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: _selectedTime,
      );
      if (pickedTime != null) {
        setState(() {
          _selectedTime = pickedTime;
          _timeController.text = _selectedTime.format(context);
          widget.onChanged(DateTime(
            _selectedDate.year,
            _selectedDate.month,
            _selectedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          ));
        });
      }
    }

    Future<void> _selectDate(BuildContext context) async {
      final DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: _selectedDate,
        firstDate: DateTime.now(),
        lastDate: DateTime(2100),
      );
      if (pickedDate != null) {
        setState(() {
          _selectedDate = pickedDate;
          _dateController.text = _selectedDate.toString().split(' ')[0];
          widget.onChanged(DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            _selectedTime.hour,
            _selectedTime.minute,
          ));
        });
      }
    }

    return Row(
      children: [
        Expanded(
          child: TextFormField(
            readOnly: true,
            controller: _dateController,
            decoration: InputDecoration(
              labelText: 'Date',
              labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
              border: OutlineInputBorder(),
            ),
            onTap: () => _selectDate(context),
          ),
        ),
        SizedBox(width: 10), // Add space between the two fields
        Expanded(
          child: TextFormField(
            readOnly: true,
            controller: _timeController,
            decoration: InputDecoration(
              labelText: 'Time',
              labelStyle: TextStyle(fontSize: 18, color: primaryColor, fontWeight: FontWeight.bold),
              border: OutlineInputBorder(),
            ),
            onTap: () => _selectTime(context),
          ),
        ),
      ],
    );
  }
}

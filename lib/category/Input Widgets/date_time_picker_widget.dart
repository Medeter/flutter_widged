import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ DatePicker และ TimePicker
class DateTimePickerWidgetExample extends StatefulWidget {
  const DateTimePickerWidgetExample({super.key});

  @override
  State<DateTimePickerWidgetExample> createState() => _DateTimePickerWidgetExampleState();
}

class _DateTimePickerWidgetExampleState extends State<DateTimePickerWidgetExample> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('DatePicker / TimePicker'),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () async {
          final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
          if (d != null) setState(() => _selectedDate = d);
        },
        child: const Text('เลือกวันที่'),
      ),
      if (_selectedDate != null) Text('วันที่ที่เลือก: ${_selectedDate!.toLocal().toString().split(' ').first}'),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () async {
          final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
          if (t != null) setState(() => _selectedTime = t);
        },
        child: const Text('เลือกเวลา'),
      ),
      if (_selectedTime != null) Text('เวลาที่เลือก: ${_selectedTime!.format(context)}'),
    ]);
  }
}

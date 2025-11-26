import 'package:flutter/material.dart';

class ToggleButtonsWidget extends StatefulWidget {
  const ToggleButtonsWidget({super.key});

  @override
  State<ToggleButtonsWidget> createState() => _ToggleButtonsWidgetState();
}

class _ToggleButtonsWidgetState extends State<ToggleButtonsWidget> {
  final List<bool> _selections = [false, false, false];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('ToggleButtons ตัวอย่าง'),
          const SizedBox(height: 12),
          ToggleButtons(
            isSelected: _selections,
            onPressed: (index) {
              setState(() {
                _selections[index] = !_selections[index];
              });
            },
            children: const [Icon(Icons.format_bold), Icon(Icons.format_italic), Icon(Icons.format_underlined)],
          ),
          const SizedBox(height: 12),
          Text('สถานะ: ' + _selections.toString()),
        ],
      ),
    );
  }
}

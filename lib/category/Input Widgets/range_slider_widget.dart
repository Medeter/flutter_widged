import 'package:flutter/material.dart';

class RangeSliderWidget extends StatefulWidget {
  const RangeSliderWidget({super.key});

  @override
  State<RangeSliderWidget> createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends State<RangeSliderWidget> {
  RangeValues _range = const RangeValues(20, 80);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text('เลือกช่วง: ${_range.start.round()} - ${_range.end.round()}'),
          RangeSlider(
            values: _range,
            min: 0,
            max: 100,
            onChanged: (v) => setState(() => _range = v),
          ),
        ],
      ),
    );
  }
}

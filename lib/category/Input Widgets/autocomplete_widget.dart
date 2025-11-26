import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Autocomplete
class AutocompleteWidgetExample extends StatelessWidget {
  const AutocompleteWidgetExample({super.key});

  static const _kOptions = <String>['Apple', 'Banana', 'Cherry', 'Date', 'Fig', 'Grape', 'Kiwi'];

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Autocomplete: เติมข้อความอัตโนมัติ'),
      const SizedBox(height: 8),
      Autocomplete<String>(
        optionsBuilder: (TextEditingValue textEditingValue) {
          if (textEditingValue.text.isEmpty) return const Iterable<String>.empty();
          return _kOptions.where((option) => option.toLowerCase().contains(textEditingValue.text.toLowerCase()));
        },
        onSelected: (selection) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('เลือก: $selection'))),
      ),
    ]);
  }
}

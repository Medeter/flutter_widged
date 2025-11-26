import 'package:flutter/material.dart';
import 'input_exports.dart';

/// หน้ารวมตัวอย่าง Input Widgets
class InputPage extends StatelessWidget {
  const InputPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'TextField / TextFormField': const TextFieldWidgetExample()},
      {'Form': const FormWidgetExample()},
      {'Checkbox': const CheckboxWidgetExample()},
      {'Radio': const RadioWidgetExample()},
      {'Switch': const SwitchWidgetExample()},
      {'Slider': const SliderWidgetExample()},
      {'DropdownButton': const DropdownWidgetExample()},
      {'DatePicker / TimePicker': const DateTimePickerWidgetExample()},
      {'Autocomplete': const AutocompleteWidgetExample()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Input Widgets'),
          bottom: TabBar(isScrollable: true, tabs: tabs.map((t) => Tab(text: t)).toList()),
        ),
        body: TabBarView(
          children: views.map((w) => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [w]),
          )).toList(),
        ),
      ),
    );
  }
}

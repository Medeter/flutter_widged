import 'package:flutter/material.dart';
import 'display_exports.dart';

/// หน้ารวมตัวอย่าง Display & Feedback
class DisplayPage extends StatelessWidget {
  const DisplayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'Card': const CardWidgetExample()},
      {'Chip/InputChip': const ChipWidgetExample()},
      {'Tooltip': const TooltipWidgetExample()},
      {'ProgressIndicator': const ProgressIndicatorWidgetExample()},
      {'Snackbar': const SnackbarWidgetExample()},
      {'AlertDialog / SimpleDialog': const DialogWidgetExample()},
      {'BottomSheet / ModalBottomSheet': const BottomSheetWidgetExample()},
      {'ExpansionPanel / ExpansionTile': const ExpansionWidgetExample()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Display & Feedback'),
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

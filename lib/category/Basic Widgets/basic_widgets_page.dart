import 'package:flutter/material.dart';
import 'basic_widgets_exports.dart';

/// หน้ารวมตัวอย่าง Basic Widgets ทั้งหมดในรูปแบบรายการเลื่อนได้
class BasicWidgetsPage extends StatelessWidget {
  const BasicWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'Text': const BasicTextWidget()},
      {'RichText': const BasicRichTextWidget()},
      {'Icon': const BasicIconWidget()},
      {'Container': const BasicContainerWidget()},
      {'SizedBox': const BasicSizedBoxWidget()},
      {'Row': const RowWidget()},
      {'Column': const ColumnWidget()},
      {'Divider / VerticalDivider': const BasicDividerWidget()},
      {'Placeholder': const BasicPlaceholderWidget()},
    ];
    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Basic Widgets'),
          bottom: TabBar(
            isScrollable: true,
            tabs: tabs.map((t) => Tab(text: t)).toList(),
          ),
        ),
        body: TabBarView(
          children: views.map((w) => SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // each view is wrapped with a title area for clarity
                // find corresponding title by index
                w,
              ],
            ),
          )).toList(),
        ),
      ),
    );
  }
}

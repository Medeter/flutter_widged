import 'package:flutter/material.dart';
import 'layout_exports.dart';

/// หน้ารวมตัวอย่าง Layout (Row/Column, Stack, Align/Center, ...)
class LayoutPage extends StatelessWidget {
  const LayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final examples = <Map<String, Widget>>[
      {'Row/Column': const RowColumnWidgetExample()},
      {'Stack': const StackWidgetExample()},
      {'Align/Center': const AlignCenterWidgetExample()},
      {'Expanded/Flexible': const ExpandedFlexibleWidgetExample()},
      {'Padding/Margin': const PaddingMarginWidgetExample()},
      {'Wrap/Flow': const WrapFlowWidgetExample()},
      {'ListView': const ListViewWidgetExample()},
      {'GridView': const GridViewWidgetExample()},
      {'SingleChildScrollView': const SingleChildScrollViewWidgetExample()},
      {'Table/CustomMultiChildLayout': const TableCustomLayoutWidgetExample()},
      {'ConstrainedBox': const ConstrainedBoxWidget()},
      {'Unconstrained / Overflow': const UnconstrainedOverflowWidget()},
      {'IntrinsicSize': const IntrinsicSizeWidget()},
    ];

    final tabs = examples.map((e) => e.keys.first).toList();
    final views = examples.map((e) => e.values.first).toList();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Layout'),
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

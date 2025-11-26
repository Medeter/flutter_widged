import 'package:flutter/material.dart';

/// ตัวอย่าง CustomScrollView พร้อม Slivers แบบง่าย
class CustomScrollViewWidgetExample extends StatelessWidget {
  const CustomScrollViewWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Card(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(pinned: true, expandedHeight: 100, flexibleSpace: const FlexibleSpaceBar(title: Text('Sliver AppBar'))),
            SliverList(delegate: SliverChildBuilderDelegate((context, index) => ListTile(title: Text('รายการ ${index + 1}')), childCount: 10)),
          ],
        ),
      ),
    );
  }
}

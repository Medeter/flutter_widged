import 'package:flutter/material.dart';
import 'platform_specific_exports.dart';

class PlatformSpecificPage extends StatelessWidget {
  const PlatformSpecificPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Platform Specific'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Material'),
              Tab(text: 'Cupertino'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            MaterialWidgetsExample(),
            CupertinoWidgetsExample(),
          ],
        ),
      ),
    );
  }
}

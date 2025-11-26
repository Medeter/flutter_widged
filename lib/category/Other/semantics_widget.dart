import 'package:flutter/material.dart';

class SemanticsWidget extends StatelessWidget {
  const SemanticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        label: 'ปุ่มเพิ่ม',
        hint: 'กดเพื่อเพิ่มรายการ',
        child: ElevatedButton(onPressed: () {}, child: const Text('เพิ่ม')),
      ),
    );
  }
}

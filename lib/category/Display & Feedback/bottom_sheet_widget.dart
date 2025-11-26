import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ BottomSheet / ModalBottomSheet
class BottomSheetWidgetExample extends StatelessWidget {
  const BottomSheetWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('BottomSheet / ModalBottomSheet: แผ่นเลื่อนจากด้านล่าง'),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () => showModalBottomSheet(context: context, builder: (ctx) => SizedBox(height: 200, child: Center(child: Text('Modal Bottom Sheet')))),
        child: const Text('แสดง ModalBottomSheet'),
      ),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () {
          final controller = Scaffold.of(context).showBottomSheet((ctx) => Container(height: 120, color: Colors.grey.shade200, child: const Center(child: Text('Persistent Bottom Sheet'))));
          Future.delayed(const Duration(seconds: 3), () => controller.close());
        },
        child: const Text('แสดง BottomSheet (ชั่วคราว)'),
      ),
    ]);
  }
}

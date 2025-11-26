import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ AlertDialog และ SimpleDialog
class DialogWidgetExample extends StatelessWidget {
  const DialogWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('AlertDialog / SimpleDialog: กล่องแจ้งเตือน'),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () => showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('แจ้งเตือน'), content: const Text('นี่คือ AlertDialog'), actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK'))])),
        child: const Text('แสดง AlertDialog'),
      ),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () => showDialog(context: context, builder: (ctx) => SimpleDialog(title: const Text('ตัวเลือก'), children: [SimpleDialogOption(child: const Text('A'), onPressed: () => Navigator.of(ctx).pop()), SimpleDialogOption(child: const Text('B'), onPressed: () => Navigator.of(ctx).pop())])),
        child: const Text('แสดง SimpleDialog'),
      ),
    ]);
  }
}

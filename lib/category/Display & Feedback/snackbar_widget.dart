import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Snackbar
class SnackbarWidgetExample extends StatelessWidget {
  const SnackbarWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Snackbar: ข้อความแจ้งเตือนชั่วคราว'),
      const SizedBox(height: 8),
      ElevatedButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('นี่คือ Snackbar'))),
        child: const Text('แสดง Snackbar'),
      ),
    ]);
  }
}

import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ Tooltip
class TooltipWidgetExample extends StatelessWidget {
  const TooltipWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Tooltip: ข้อความช่วยเหลือเมื่อวางเมาส์หรือกดค้าง'),
      const SizedBox(height: 8),
      Row(children: const [
        Tooltip(message: 'ข้อความชี้แนะสำหรับไอคอน', child: Icon(Icons.info)),
        SizedBox(width: 12),
        Tooltip(message: 'ปุ่มช่วย', child: Icon(Icons.help_outline)),
      ]),
    ]);
  }
}

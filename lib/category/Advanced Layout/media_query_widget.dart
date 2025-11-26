import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ MediaQuery เพื่ออ่านขนาดหน้าจอและ orientation
class MediaQueryWidgetExample extends StatelessWidget {
  const MediaQueryWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('MediaQuery: อ่านขนาดหน้าจอ / orientation'),
      const SizedBox(height: 8),
      Text('ขนาดหน้าจอ: ${mq.size.width.toStringAsFixed(0)} x ${mq.size.height.toStringAsFixed(0)}'),
      Text('Orientation: ${mq.orientation == Orientation.portrait ? 'แนวตั้ง' : 'แนวนอน'}'),
      Text('Device Pixel Ratio: ${mq.devicePixelRatio}'),
    ]);
  }
}

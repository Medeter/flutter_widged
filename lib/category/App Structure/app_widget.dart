import 'package:flutter/material.dart';

/// ตัวอย่างการใช้ MaterialApp / CupertinoApp
class AppWidgetExample extends StatelessWidget {
  const AppWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Widgets ระดับสูงสุด: MaterialApp / CupertinoApp'),
        SizedBox(height: 8),
        Text('MaterialApp ใช้สำหรับแอปที่ใช้ Material design และกำหนด Theme, routes, locale ฯลฯ'),
        SizedBox(height: 8),
        Text('CupertinoApp ใช้สำหรับ UI แบบ iOS (Cupertino) เพื่อให้ความรู้สึกเนทีฟของ iOS'),
      ],
    );
  }
}

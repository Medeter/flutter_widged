import 'package:flutter/material.dart';
import '../widgets/widget_index.dart';

/// HomeScreen - หน้าเริ่มต้นของแอปฯ
/// ปัจจุบันจะแสดง `WidgetIndex` ซึ่งเป็นเมนูหมวดหมู่ของ Widgets
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WidgetIndex();
  }
}

import 'package:flutter/material.dart';
import '../category/Basic Widgets/basic_widgets_page.dart';
import '../category/App Structure/app_structure_page.dart';
import '../category/Layout/layout_page.dart';
// import '../category/Extras/extras_page.dart';
import '../category/Input Widgets/input_page.dart';
import '../category/Buttons/buttons_page.dart';
import '../category/Display & Feedback/display_page.dart';
import '../category/Animation/animation_page.dart';
import '../category/Advanced Layout/advanced_layout_page.dart';
import '../category/Other/other_page.dart';
import '../category/Platform Specific/platform_specific_page.dart';

/// ตัวอย่าง WidgetIndex แบบเรียบง่าย
/// แสดงรายการหมวดหมู่ที่มี (อ่านจากโฟลเดอร์ `lib/category` ของโปรเจค)
class WidgetIndex extends StatelessWidget {
  const WidgetIndex({super.key});

  // Keep a small static list that mirrors the folder names under lib/category
  static const List<String> categories = [
    'Basic Widgets',
    'App Structure',
    'Layout',
    'Input Widgets',
    'Buttons',
    'Display & Feedback',
    'Animation',
    'Advanced Layout',
    'Platform Specific',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Catalog')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final key = categories[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.folder),
              title: Text(key),
              subtitle: const Text('แตะเพื่อเปิดหมวดหมู่'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                if (key == 'Basic Widgets') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BasicWidgetsPage()));
                  return;
                }

                if (key == 'App Structure') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AppStructurePage()));
                  return;
                }

                if (key == 'Layout') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LayoutPage()));
                  return;
                }

                if (key == 'Input Widgets') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const InputPage()));
                  return;
                }

                if (key == 'Buttons') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ButtonsPage()));
                  return;
                }

                if (key == 'Display & Feedback') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DisplayPage()));
                  return;
                }

                if (key == 'Animation') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AnimationPage()));
                  return;
                }

                if (key == 'Advanced Layout') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdvancedLayoutPage()));
                  return;
                }

                if (key == 'Other') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OtherPage()));
                  return;
                }

                if (key == 'Platform Specific') {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PlatformSpecificPage()));
                  return;
                }
                // Fallback: show instructions when page is not available
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(key),
                    content: const Text(
                      'ยังไม่มีหน้าของหมวดหมู่นี้\n\n'
                      'สร้างไฟล์ Dart ภายใต้ lib/category/<category name> แล้วเชื่อมเข้ากับแอป',
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK')),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

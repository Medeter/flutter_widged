import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class GraphsPage extends StatefulWidget {
  const GraphsPage({Key? key}) : super(key: key);

  @override
  State<GraphsPage> createState() => _GraphsPageState();
}

class _GraphsPageState extends State<GraphsPage> {
  late final Map<String, Map<String, int>> _data;
  late final Map<String, Map<String, Color>> _colors;

  @override
  void initState() {
    super.initState();
    _prepareColors();
    _simulateData(seed: 42);
  }

  void _prepareColors() {
    _colors = {
      'เป็นสัด': {
        'ปกติ': Colors.green,
        'ตรวมพร้อมผสมพันธุ์': Colors.orange,
        'ตรวจสอบการเป็นสัด': Colors.yellow,
      },
      'สุขภาพ': {
        'ปกติ': Colors.green,
        'ต้องให้ความสนใจการกิน': Colors.orange,
        'กินน้อยเกินไป': Colors.pink,
        'การเคี้ยวเอื้องที่ลดลง': Colors.red.shade700,
        'การพักที่เพิ่มขึ้น': Colors.green.shade800,
        'ไม่ค่อยเคลื่อนไหว': Colors.lightBlue,
        'การพักระยะเวลานาน': Colors.blue.shade800,
        'นอนนานเกินไป': Colors.purple,
        'ต้องให้ความสนใจในการติดตามสุขภาพ': Colors.yellow,
        'โคที่ต้องติดตามด่วนในเรื่องสุขภาพ': Colors.deepOrange,
      },
      'พฤติกรรม': {
        'ปกติ': Colors.green,
        'การกินน้อยลง': Colors.deepOrange,
        'เคี้ยวน้อยลง': Colors.yellow,
        'จังหวะการเดินลดลง': Colors.green.shade800,
        'นอนเยอะขึ้น': Colors.purple,
        'นอนน้อยลง': Colors.orange,
      },
      'ป้ายคล้องคอ': {
        'ปกติ': Colors.green,
        'ป้ายขากลับหัว': Colors.purple,
        'ป้ายคอตำแหน่งไม่ถูกต้อง': Colors.orange,
        'ป้านคอกลับหลัง': Colors.blue,
        'แท็กอาจแยกออกจากวัว': Colors.yellow,
        'วัวอาจอยู่ไกลจากเสาสัญญาน': Colors.deepOrange,
      },
    };
  }

  void _simulateData({int seed = 0}) {
    final rnd = Random(seed);
    _data = {
      'เป็นสัด': {
        'ปกติ': 50 + rnd.nextInt(30),
        'ตรวมพร้อมผสมพันธุ์': 5 + rnd.nextInt(15),
        'ตรวจสอบการเป็นสัด': 3 + rnd.nextInt(10),
      },
      'สุขภาพ': {
        'ปกติ': 120 + rnd.nextInt(40),
        'ต้องให้ความสนใจการกิน': 8 + rnd.nextInt(12),
        'กินน้อยเกินไป': 4 + rnd.nextInt(8),
        'การเคี้ยวเอื้องที่ลดลง': 2 + rnd.nextInt(6),
        'การพักที่เพิ่มขึ้น': 6 + rnd.nextInt(8),
        'ไม่ค่อยเคลื่อนไหว': 3 + rnd.nextInt(6),
        'การพักระยะเวลานาน': 2 + rnd.nextInt(5),
        'นอนนานเกินไป': 1 + rnd.nextInt(4),
        'ต้องให้ความสนใจในการติดตามสุขภาพ': 5 + rnd.nextInt(8),
        'โคที่ต้องติดตามด่วนในเรื่องสุขภาพ': 1 + rnd.nextInt(4),
      },
      'พฤติกรรม': {
        'ปกติ': 100 + rnd.nextInt(30),
        'การกินน้อยลง': 6 + rnd.nextInt(10),
        'เคี้ยวน้อยลง': 5 + rnd.nextInt(8),
        'จังหวะการเดินลดลง': 4 + rnd.nextInt(6),
        'นอนเยอะขึ้น': 3 + rnd.nextInt(8),
        'นอนน้อยลง': 6 + rnd.nextInt(7),
      },
      'ป้ายคล้องคอ': {
        'ปกติ': 140 + rnd.nextInt(30),
        'ป้ายขากลับหัว': 2 + rnd.nextInt(4),
        'ป้ายคอตำแหน่งไม่ถูกต้อง': 3 + rnd.nextInt(6),
        'ป้านคอกลับหลัง': 1 + rnd.nextInt(4),
        'แท็กอาจแยกออกจากวัว': 2 + rnd.nextInt(5),
        'วัวอาจอยู่ไกลจากเสาสัญญาน': 2 + rnd.nextInt(6),
      },
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลกราฟวัว'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSectionCard(
              title: 'เป็นสัด',
              icon: Icons.pregnant_woman,
              data: _data['เป็นสัด']!,
              colors: _colors['เป็นสัด']!,
            ),
            const SizedBox(height: 12),
            _buildSectionCard(
              title: 'สุขภาพ',
              icon: Icons.health_and_safety,
              data: _data['สุขภาพ']!,
              colors: _colors['สุขภาพ']!,
            ),
            const SizedBox(height: 12),
            _buildSectionCard(
              title: 'พฤติกรรม',
              icon: Icons.pets,
              data: _data['พฤติกรรม']!,
              colors: _colors['พฤติกรรม']!,
            ),
            const SizedBox(height: 12),
            _buildSectionCard(
              title: 'ป้ายคล้องคอ',
              icon: Icons.watch,
              data: _data['ป้ายคล้องคอ']!,
              colors: _colors['ป้ายคล้องคอ']!,
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                'หมายเหตุ: จำนวนเป็นข้อมูลจำลองย้อนหลัง 2 ชม.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Map<String, int> data,
    required Map<String, Color> colors,
  }) {
    final total = data.values.fold<int>(0, (p, e) => p + e);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.12),
                  child: Icon(icon, color: Theme.of(context).primaryColor),
                ),
                const SizedBox(width: 12),
                Flexible(
                  flex: 1,
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('พบ $total ตัว', style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('จำนวนโค(ตัว) ย้อนหลัง 2 ชม.', textAlign: TextAlign.right, style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Bar chart representation (horizontal bars) for clarity and balance
            Column(
              children: _buildBarItems(data, colors),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildPieSections(Map<String, int> data, Map<String, Color> colors) {
    final total = data.values.fold<double>(0, (p, e) => p + e).toDouble();
    if (total <= 0) return [];

    final sorted = data.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sorted.map((e) {
      final value = e.value.toDouble();
      final color = colors[e.key] ?? Colors.grey;
      return PieChartSectionData(
        color: color,
        value: value,
        title: '${e.value}',
        radius: 36,
        titleStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
        titlePositionPercentageOffset: 0.6,
      );
    }).toList();
  }

  List<Widget> _buildBarItems(Map<String, int> data, Map<String, Color> colors) {
    final maxVal = data.values.isNotEmpty ? data.values.reduce((a, b) => a > b ? a : b).toDouble() : 1.0;
    return data.entries.map((e) {
      final color = colors[e.key] ?? Colors.grey;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Container(width: 18, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
            const SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: Text(
                e.key,
                style: const TextStyle(fontSize: 13),
                softWrap: true,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 6,
              child: LayoutBuilder(builder: (context, constraints) {
                final fraction = maxVal > 0 ? (e.value / maxVal).clamp(0.0, 1.0) : 0.0;
                return Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: fraction,
                      child: Container(
                        height: 22,
                        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
                      ),
                    ),
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text('${e.value}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      );
    }).toList();
  }
}

// You can use this page by routing to `GraphsPage()` from your app.

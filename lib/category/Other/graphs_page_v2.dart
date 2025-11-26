import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Experimental V2 graphs page: compact rows with a mini sparkline + progress bar
class GraphsPageV2 extends StatefulWidget {
  const GraphsPageV2({Key? key}) : super(key: key);

  @override
  State<GraphsPageV2> createState() => _GraphsPageV2State();
}

class _GraphsPageV2State extends State<GraphsPageV2> {
  late final Map<String, Map<String, dynamic>> _data; // section -> status -> {count, trend}
  late final Map<String, Map<String, Color>> _colors;

  @override
  void initState() {
    super.initState();
    _prepareColors();
    _simulateDataV2(seed: 99);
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
        'โคที่ต้องติดตามด่วนในเรื่องสุขภาพ': Colors.deepOrange,
      },
      'พฤติกรรม': {
        'ปกติ': Colors.green,
        'การกินน้อยลง': Colors.deepOrange,
        'เคี้ยวน้อยลง': Colors.yellow,
      },
      'ป้ายคล้องคอ': {
        'ปกติ': Colors.green,
        'ป้ายคอตำแหน่งไม่ถูกต้อง': Colors.orange,
        'วัวอาจอยู่ไกลจากเสาสัญญาน': Colors.deepOrange,
      },
    };
  }

  void _simulateDataV2({int seed = 0}) {
    final rnd = Random(seed);
    Map<String, Map<String, dynamic>> makeSection(List<String> keys, int base) {
      final Map<String, Map<String, dynamic>> m = {};
      for (var k in keys) {
        final count = base + rnd.nextInt(max(1, base ~/ 4 + 1));
        // create a 6-point recent trend around count
        final trend = List<int>.generate(6, (i) => max(0, count + rnd.nextInt(7) - 3));
        m[k] = {'count': count, 'trend': trend};
      }
      return m;
    }

    _data = {
      'เป็นสัด': makeSection(['ปกติ', 'ตรวมพร้อมผสมพันธุ์', 'ตรวจสอบการเป็นสัด'], 40),
      'สุขภาพ': makeSection([
        'ปกติ',
        'ต้องให้ความสนใจการกิน',
        'กินน้อยเกินไป',
        'โคที่ต้องติดตามด่วนในเรื่องสุขภาพ'
      ], 110),
      'พฤติกรรม': makeSection(['ปกติ', 'การกินน้อยลง', 'เคี้ยวน้อยลง'], 90),
      'ป้ายคล้องคอ': makeSection(['ปกติ', 'ป้ายคอตำแหน่งไม่ถูกต้อง', 'วัวอาจอยู่ไกลจากเสาสัญญาน'], 130),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Graphs V2 - ทดลองแบบใหม่')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _data.keys.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, idx) {
          final section = _data.keys.elementAt(idx);
          return _buildSection(section, _data[section]!, _colors[section] ?? {});
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => _simulateDataV2(seed: DateTime.now().millisecondsSinceEpoch % 1000)),
        label: const Text('Refresh'),
        icon: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildSection(String title, Map<String, dynamic> sectionData, Map<String, Color> colors) {
    final total = sectionData.values.fold<int>(0, (p, v) => p + (v['count'] as int));
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const Spacer(),
            Text('รวม $total ตัว', style: const TextStyle(fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 10),
          ...sectionData.entries.map((e) => _buildRowItem(e.key, e.value['count'] as int, List<int>.from(e.value['trend'] as List<int>), colors[e.key] ?? Colors.grey)).toList(),
        ]),
      ),
    );
  }

  Widget _buildRowItem(String label, int count, List<int> trend, Color color) {
    final maxOfSection = _sectionMax(label);
    final fraction = maxOfSection > 0 ? (count / maxOfSection).clamp(0.0, 1.0) : 0.0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Container(width: 14, height: 14, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: Text(label, style: const TextStyle(fontSize: 14)),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 100,
          height: 36,
          child: _miniSparkline(trend, color),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 4,
          child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            SizedBox(
              height: 18,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(value: fraction, color: color, backgroundColor: Colors.grey.shade200),
              ),
            ),
            const SizedBox(height: 6),
            Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
          ]),
        ),
      ]),
    );
  }

  double _sectionMax(String label) {
    // Determine a sensible max within the same section by looking up across sections in _data
    for (var sec in _data.values) {
      if (sec.containsKey(label)) {
        final vals = sec.values.map((v) => v['count'] as int).toList();
        return vals.isNotEmpty ? vals.reduce((a, b) => a > b ? a : b).toDouble() : 1.0;
      }
    }
    return 1.0;
  }

  Widget _miniSparkline(List<int> points, Color color) {
    if (points.isEmpty) return const SizedBox.shrink();
    final spots = <FlSpot>[];
    for (var i = 0; i < points.length; i++) {
      spots.add(FlSpot(i.toDouble(), points[i].toDouble()));
    }
    final maxY = points.reduce((a, b) => a > b ? a : b).toDouble();
    final minY = points.reduce((a, b) => a < b ? a : b).toDouble();
    return LineChart(
      LineChartData(
        minY: minY.toDouble(),
        maxY: maxY.toDouble(),
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineTouchData: LineTouchData(enabled: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: color,
            dotData: FlDotData(show: false),
            belowBarData: BarAreaData(show: true, color: color.withOpacity(0.15)),
            barWidth: 2,
          ),
        ],
      ),
    );
  }
}

// Use `GraphsPageV2()` to try an alternate visualization.

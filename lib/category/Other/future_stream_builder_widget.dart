import 'dart:async';
import 'package:flutter/material.dart';

class FutureStreamBuilderWidget extends StatelessWidget {
  const FutureStreamBuilderWidget({super.key});

  Future<String> _fakeFetch() async {
    await Future.delayed(const Duration(seconds: 2));
    return 'ข้อมูลจาก Future เสร็จแล้ว';
  }

  Stream<int> _counterStream() async* {
    for (var i = 1; i <= 5; i++) {
      await Future.delayed(const Duration(seconds: 1));
      yield i;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('FutureBuilder ตัวอย่าง', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          FutureBuilder<String>(
            future: _fakeFetch(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LinearProgressIndicator();
              }
              if (snapshot.hasError) {
                return Text('เกิดข้อผิดพลาด: \\${snapshot.error}');
              }
              return Text('ผลลัพธ์: \\${snapshot.data}');
            },
          ),
          const SizedBox(height: 16),
          const Text('StreamBuilder ตัวอย่าง', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          StreamBuilder<int>(
            stream: _counterStream(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Text('รอข้อมูล...');
              return Text('ค่าล่าสุดจาก stream: \\${snapshot.data}');
            },
          ),
          const SizedBox(height: 8),
          const Text('ตัวอย่างนี้แสดงการผสาน UI กับข้อมูล asynchronous'),
        ],
      ),
    );
  }
}

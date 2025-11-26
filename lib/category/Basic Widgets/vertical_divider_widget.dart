import 'package:flutter/material.dart';

class VerticalDividerWidget extends StatelessWidget {
  const VerticalDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VerticalDivider'),
      ),
      body: const Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('Item 1'),
            SizedBox(height: 50, child: VerticalDivider(
              width: 20,
              thickness: 2,
              indent: 10,
              endIndent: 10,
              color: Colors.grey,
            )),
            Text('Item 2'),
          ],
        ),
      ),
    );
  }
}

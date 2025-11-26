import 'package:flutter/material.dart';

class DataTableWidget extends StatelessWidget {
  const DataTableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Name')),
          DataColumn(label: Text('Age')),
          DataColumn(label: Text('Role')),
        ],
        rows: const [
          DataRow(cells: [DataCell(Text('Alice')), DataCell(Text('30')), DataCell(Text('Admin'))]),
          DataRow(cells: [DataCell(Text('Bob')), DataCell(Text('25')), DataCell(Text('User'))]),
        ],
      ),
    );
  }
}

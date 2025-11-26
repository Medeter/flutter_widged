import 'package:flutter/material.dart';

class PaginatedDataTableWidget extends StatefulWidget {
  const PaginatedDataTableWidget({super.key});

  @override
  State<PaginatedDataTableWidget> createState() => _PaginatedDataTableWidgetState();
}

class _SimpleDataSource extends DataTableSource {
  final List<List<String>> _data;
  _SimpleDataSource(this._data);

  @override
  DataRow? getRow(int index) {
    if (index >= _data.length) return null;
    final row = _data[index];
    return DataRow.byIndex(index: index, cells: [for (var c in row) DataCell(Text(c))]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => _data.length;

  @override
  int get selectedRowCount => 0;
}

class _PaginatedDataTableWidgetState extends State<PaginatedDataTableWidget> {
  late final _SimpleDataSource _source;

  @override
  void initState() {
    super.initState();
    final data = List.generate(50, (i) => ['Name ${i + 1}', '${20 + (i % 30)}', i % 2 == 0 ? 'Admin' : 'User']);
    _source = _SimpleDataSource(data);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(8),
      child: PaginatedDataTable(
        header: const Text('ตารางข้อมูลตัวอย่าง'),
        columns: const [
          DataColumn(label: Text('Name')),
          DataColumn(label: Text('Age')),
          DataColumn(label: Text('Role')),
        ],
        source: _source,
        rowsPerPage: 10,
      ),
    );
  }
}

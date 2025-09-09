import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('simulationBox');
  runApp(const MaterialApp(home: ViewSimulation()));
}

class Record {
  final String sheelon;
  final String moed;
  final String shana;
  final int sheela;
  final int seifa;
  final int timeMs;

  Record({
    required this.sheelon,
    required this.moed,
    required this.shana,
    required this.sheela,
    required this.seifa,
    required this.timeMs,
  });
}

class ViewSimulation extends StatefulWidget {
  const ViewSimulation({Key? key}) : super(key: key);

  @override
  State<ViewSimulation> createState() => _ViewSimulationState();
}

class _ViewSimulationState extends State<ViewSimulation> {
  late final Box box;
  List<Record> records = [];
  Map<String, bool> expandedStates = {};

  @override
  void initState() {
    super.initState();
    box = Hive.box('simulationBox');
    _loadRecordsFromBox();
  }

  void _loadRecordsFromBox() {
    records.clear();
    for (var key in box.keys) {
      try {
        final keyStr = key.toString();
       final regex = RegExp(
    r'time_moed_([^_]+)_shana_([^_]+)_sheelon_([^_]+)_sheela_(\d+)_seifa_(\d+)');

        final match = regex.firstMatch(keyStr);
        if (match != null) {
          final moed = match.group(1)!;
          final shana = match.group(2)!;
          final sheelon = match.group(3)!;
          final sheela = int.parse(match.group(4)!);
          final seifa = int.parse(match.group(5)!);
          final timeMs = box.get(key);

          records.add(Record(
              moed: moed,
              shana: shana,
              sheelon: sheelon,
              sheela: sheela,
              seifa: seifa,
              timeMs: timeMs));
        }
      } catch (e) {
        // התעלם מחריגות
      }
    }
    setState(() {});
  }

  String _formatDuration(int milliseconds) {
    final duration = Duration(milliseconds: milliseconds);
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Widget _buildButtonWithTable(String key) {
    final isExpanded = expandedStates[key] ?? false;
    final parts = key.split(' | ');
    if (parts.length < 3) {
      return const SizedBox.shrink();
    }
    final sheelon = parts[0];
    final moed = parts[1];
    final shana = parts[2];

    final filtered = records
        .where((r) =>
            r.sheelon == sheelon && r.moed == moed && r.shana == shana)
        .toList()
      ..sort((a, b) {
        if (a.sheela != b.sheela) return a.sheela - b.sheela;
        return a.seifa - b.seifa;
      });

    Map<int, int> sumTimeBySheela = {};
    for (var r in filtered) {
      sumTimeBySheela[r.sheela] = (sumTimeBySheela[r.sheela] ?? 0) + r.timeMs;
    }

    final totalTimeMs = filtered.fold<int>(0, (prev, r) => prev + r.timeMs);

    List<DataRow> rows = [];
    int? lastSheela;
    for (var r in filtered) {
      if (lastSheela != null && lastSheela != r.sheela) {
        // שורה לסיכום זמן כולל של שאלה קודמת
        rows.add(
          DataRow(
            color: MaterialStateProperty.all(Colors.grey.shade300),
            cells: [
              const DataCell(Text('')),
              DataCell(Text('זמן כולל שאלה $lastSheela',
                  style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text(_formatDuration(sumTimeBySheela[lastSheela] ?? 0),
                  style: const TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
        );
      }

      rows.add(
        DataRow(cells: [
          DataCell(Text(r.sheela.toString())),
          DataCell(Text(r.seifa.toString())),
          DataCell(Text(_formatDuration(r.timeMs))),
        ]),
      );

      lastSheela = r.sheela;
    }

    if (lastSheela != null) {
      // סיכום לשאלה האחרונה
      rows.add(
        DataRow(
          color: MaterialStateProperty.all(Colors.grey.shade300),
          cells: [
            const DataCell(Text('')),
            DataCell(Text('זמן כולל שאלה $lastSheela',
                style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_formatDuration(sumTimeBySheela[lastSheela] ?? 0),
                style: const TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      );
    }

    // סיכום כולל סימולציה
    rows.add(
      DataRow(
        color: MaterialStateProperty.all(Colors.blue.shade200),
        cells: [
          const DataCell(Text('')),
          const DataCell(Text('זמן כולל סימולציה',
              style: TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Text(_formatDuration(totalTimeMs),
              style: const TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isExpanded ? Colors.blue.shade300 : null,
          ),
          onPressed: () {
            setState(() {
              expandedStates[key] = !isExpanded;
            });
          },
          child: Text(key, style: const TextStyle(fontSize: 18)),
        ),
        if (isExpanded)
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('שאלה')),
                  DataColumn(label: Text('סעיף')),
                  DataColumn(label: Text('זמן')),
                ],
                rows: rows,
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final uniqueKeys = <String>{};
    for (var r in records) {
      uniqueKeys.add('${r.sheelon} | ${r.moed} | ${r.shana}');
    }
    final sortedKeys = uniqueKeys.toList()..sort();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('תצוגת סימולציות')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: records.isEmpty
              ? const Center(child: Text('אין נתונים להצגה'))
              : ListView(
                  children: sortedKeys.map(_buildButtonWithTable).toList(),
                ),
        ),
      ),
    );
  }
} 
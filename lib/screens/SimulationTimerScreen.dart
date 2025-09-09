import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SimulationTimerScreen extends StatefulWidget {
  const SimulationTimerScreen({super.key});

  @override
  State<SimulationTimerScreen> createState() => _SimulationTimerScreenState();
}

class _SimulationTimerScreenState extends State<SimulationTimerScreen> {
  final TextEditingController questionnaireController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  final TextEditingController chapterController = TextEditingController();
  final TextEditingController questionController = TextEditingController();
  final TextEditingController sectionController = TextEditingController();

  bool timerStarted = false;
  late Stopwatch stopwatch;
  late Box simulationBox;

  @override
  void initState() {
    super.initState();
    stopwatch = Stopwatch();
    _initHive();
  }

  Future<void> _initHive() async {
    await Hive.initFlutter();
    simulationBox = await Hive.openBox('simulations');
  }

  void _startTimer() {
    setState(() {
      timerStarted = true;
    });
    stopwatch.start();
  }

  void _saveEntry(String type) {
    final duration = stopwatch.elapsed;
    final entry = {
      'שאלון': questionnaireController.text,
      'מועד': dateController.text,
      'שנה': yearController.text,
      'פרק': chapterController.text,
      'שאלה': questionController.text,
      'סעיף': sectionController.text,
      'משך': duration.inSeconds,
      'סוג': type,
      'תאריך': DateTime.now().toIso8601String(),
    };

    simulationBox.add(entry);

    // ניקוי רק של שדות סעיף/שאלה/פרק
    chapterController.clear();
    questionController.clear();
    sectionController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final timerText = stopwatch.isRunning
        ? (stopwatch.elapsed.inMinutes.toString().padLeft(2, '0') +
            ':' +
            (stopwatch.elapsed.inSeconds % 60).toString().padLeft(2, '0'))
        : '00:00';

    return Scaffold(
      appBar: AppBar(title: const Text('סימולציה - מדידת זמנים')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Align(
              alignment: Alignment.topRight,
              child: Text(
                'בס״ד',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),

            // שדות שאלון מועד שנה
            _buildInputField('שאלון', questionnaireController),
            _buildInputField('מועד', dateController),
            _buildInputField('שנה', yearController),
            const SizedBox(height: 16),

            if (!timerStarted)
              Center(
                child: ElevatedButton(
                  onPressed: _startTimer,
                  child: const Text('התחל טיימר'),
                ),
              ),

            if (timerStarted) ...[
              const SizedBox(height: 20),
              Center(
                child: Text(
                  timerText,
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 24),

              _buildInputField('פרק', chapterController),
              _buildInputField('שאלה', questionController),
              _buildInputField('סעיף', sectionController),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _saveEntry('סעיף');
                      setState(() {}); // Refresh
                    },
                    child: const Text('סעיף הבא'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _saveEntry('שאלה');
                      setState(() {});
                    },
                    child: const Text('שאלה הבאה'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    questionnaireController.dispose();
    dateController.dispose();
    yearController.dispose();
    chapterController.dispose();
    questionController.dispose();
    sectionController.dispose();
    super.dispose();
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('simulationBox');
  runApp(const MaterialApp(home: NewSimulation()));
}

class NewSimulation extends StatefulWidget {
  const NewSimulation({Key? key}) : super(key: key);

  @override
  State<NewSimulation> createState() => _SimulationScreenState();
}

class _SimulationScreenState extends State<NewSimulation> {
  final TextEditingController shanaController = TextEditingController();
  final TextEditingController sheelaController = TextEditingController();
  final TextEditingController seifaController = TextEditingController();
  final TextEditingController moedController = TextEditingController();

  final Box box = Hive.box('simulationBox');

  Stopwatch stopwatch = Stopwatch();
  Timer? timer;

  bool isSimulationStarted = false;
  bool showButtons = false;
  int elapsedSeconds = 0;

  int currentSheela = 0;
  int currentSeifa = 0;

  String? selectedMoed;
  String? selectedSheelon; // שאלון

  final List<String> sheelonOptions = ['571', '572'];

  @override
  void dispose() {
    timer?.cancel();
    shanaController.dispose();
    sheelaController.dispose();
    seifaController.dispose();
    moedController.dispose();
    super.dispose();
  }

  void startSimulation() {
    final moedText = moedController.text.trim();
    if (moedText.isEmpty || selectedSheelon == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('אנא מלא את מועד והשאלון')),
      );
      return;
    }

    if (shanaController.text.isEmpty ||
        sheelaController.text.isEmpty ||
        seifaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('אנא מלא את כל השדות')),
      );
      return;
    }

    selectedMoed = moedText;
    currentSheela = int.tryParse(sheelaController.text) ?? 0;
    currentSeifa = int.tryParse(seifaController.text) ?? 0;

    stopwatch.reset();
    stopwatch.start();

    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        elapsedSeconds = stopwatch.elapsed.inSeconds;
      });
    });

    setState(() {
      isSimulationStarted = true;
      showButtons = true;
    });
  }

  void saveSectionTime() {
    final moed = selectedMoed!;
    final sheelon = selectedSheelon!;
    final shana = shanaController.text.trim();
    final sheela = currentSheela;
    final seifa = currentSeifa;
    final key =
        'time_moed_${moed}_shana_${shana}_sheelon_${sheelon}_sheela_${sheela}_seifa_${seifa}';

    final int elapsedMs = stopwatch.elapsedMilliseconds;
    box.put(key, elapsedMs);
  }

  void nextSeifa() {
    saveSectionTime();
    stopwatch.reset();
    stopwatch.start();

    setState(() {
      currentSeifa += 1;
      elapsedSeconds = 0;
      seifaController.text = currentSeifa.toString();
    });
  }

  void nextSheela() {
    saveSectionTime();
    stopwatch.reset();
    stopwatch.start();

    setState(() {
      currentSheela += 1;
      currentSeifa = 1;
      sheelaController.text = currentSheela.toString();
      seifaController.text = currentSeifa.toString();
      elapsedSeconds = 0;
    });
  }

  void finishSheela() {
    saveSectionTime();
    stopwatch.reset();
    stopwatch.stop();

    setState(() {
      elapsedSeconds = 0;
      showButtons = false;
      isSimulationStarted = false;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('סיום שאלה נשמר')));
  }

  void finishTest() {
    saveSectionTime();
    stopwatch.stop();
    timer?.cancel();

    setState(() {
      showButtons = false;
      isSimulationStarted = false;
      elapsedSeconds = 0;
    });

    _showSummaryDialog();
  }

  void _showSummaryDialog() {
    final moed = selectedMoed!;
    final sheelon = selectedSheelon!;
    final shana = shanaController.text.trim();

    final relevantKeys = box.keys.where((key) {
      final keyStr = key.toString();
      return keyStr.contains('moed_$moed') &&
          keyStr.contains('shana_$shana') &&
          keyStr.contains('sheelon_$sheelon');
    }).toList();

    String summary = 'פירוט סימולציה\n\n';
    summary += 'שאלון: $sheelon\n';
    summary += 'מועד: $moed\n';
    summary += 'שנה: $shana\n\n';

    if (relevantKeys.isEmpty) {
      summary += 'אין נתוני זמן לשמירה.';
    } else {
      for (var key in relevantKeys) {
        final timeMs = box.get(key);
        final duration = Duration(milliseconds: timeMs);
        final minutes =
            duration.inMinutes.remainder(60).toString().padLeft(2, '0');
        final seconds =
            duration.inSeconds.remainder(60).toString().padLeft(2, '0');
        summary += '$key : $minutes:$seconds\n';
      }
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('סיכום סימולציה'),
        content: SingleChildScrollView(child: Text(summary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('סגור'),
          ),
        ],
      ),
    );
  }

  Widget buildInputField(String label, TextEditingController controller,
      {TextInputType? keyboardType, bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        inputFormatters: isNumber
            ? [FilteringTextInputFormatter.digitsOnly]
            : null,
      ),
    );
  }

  Widget buildDropdownField() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        decoration: const InputDecoration(
          labelText: 'שאלון',
          border: OutlineInputBorder(),
          isDense: true,
        ),
        value: selectedSheelon,
        items: sheelonOptions
            .map((value) => DropdownMenuItem(
                  value: value,
                  child: Text(value, textDirection: TextDirection.rtl),
                ))
            .toList(),
        onChanged: (value) {
          setState(() {
            selectedSheelon = value;
          });
        },
      ),
    );
  }

  Widget buildTimerBox() {
    final minutes = (elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (elapsedSeconds % 60).toString().padLeft(2, '0');

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      margin: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blueAccent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        'זמן שעבר: $minutes:$seconds',
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
          letterSpacing: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('סימולציה')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.topRight,
                child: Text('בס"ד',
                    style:
                                            TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              buildDropdownField(), // בחירת שאלון
              buildInputField('מועד שאלון', moedController),
              buildInputField('שנה', shanaController,
                  keyboardType: TextInputType.number, isNumber: true),
              buildInputField('שאלה', sheelaController,
                  keyboardType: TextInputType.number, isNumber: true),
              buildInputField('סעיף', seifaController,
                  keyboardType: TextInputType.number, isNumber: true),
              const SizedBox(height: 12),
              if (!isSimulationStarted)
                ElevatedButton(
                  onPressed: startSimulation,
                  child: const Text('התחל סימולציה'),
                ),
              if (isSimulationStarted) ...[
                buildTimerBox(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: nextSeifa,
                      child: const Text('לסעיף הבא'),
                    ),
                    ElevatedButton(
                      onPressed: nextSheela,
                      child: const Text('לשאלה הבאה'),
                    ),
                    ElevatedButton(
                      onPressed: finishSheela,
                      child: const Text('לסיום שאלה'),
                    ),
                    ElevatedButton(
                      onPressed: finishTest,
                      child: const Text('לסיום מבחן'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
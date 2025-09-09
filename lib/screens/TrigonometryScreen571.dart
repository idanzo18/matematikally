import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

class TrigonometryScreen571 extends StatefulWidget {
  const TrigonometryScreen571({super.key});

  @override
  State<TrigonometryScreen571> createState() => _TrigonometryScreen571State();
}

class _TrigonometryScreen571State extends State<TrigonometryScreen571> {
  final Box box = Hive.box('notes');
  bool knowMode = false;

  Map<String, int> nodeStates = {
    'זהויות בסיסיות': 0,
    'זהויות מתקדמות': 0,
    'מעגל היחידה': 0,
    'טריגונומטריה במשולש': 0,
    'משפט הסינוסים': 0,
    'משפט הקוסינוסים': 0,
  };

  @override
  void initState() {
    super.initState();
    loadStates();
  }

  void loadStates() {
    setState(() {
      for (var key in nodeStates.keys) {
        nodeStates[key] = box.get('trig_$key', defaultValue: 0);
      }
    });
  }

  void saveState(String key, int value) {
    box.put('trig_$key', value);
    setState(() {
      nodeStates[key] = value;
    });
  }

  void handleNodeTap(String key) {
    if (!knowMode) {
      showTextModal(context, key, getContentForNode(key));
      return;
    }
    int current = nodeStates[key]!;
    saveState(key, current == 1 ? 2 : 1);
  }

  void showExplanationToast() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('סימון ידע: ירוק = יודע, אדום = לא יודע')));
  }

  String getContentForNode(String key) {
    return 'תוכן עבור $key';
  }

  void showTextModal(BuildContext context, String title, String content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape:
          const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.5,
        maxChildSize: 0.85,
        builder: (_, controller) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Divider(),
              Expanded(child: SingleChildScrollView(controller: controller, child: Text(content))),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildNodeButton(String label) {
    int val = nodeStates[label]!;
    Color color = val == 1
        ? Colors.green
        : val == 2
            ? Colors.red
            : Theme.of(context).primaryColor;
    return ElevatedButton(
      onPressed: () => handleNodeTap(label),
      style: ElevatedButton.styleFrom(backgroundColor: color),
      child: Text(label, textAlign: TextAlign.center),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('טריגונומטריה')),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  knowMode = !knowMode;
                });
                showExplanationToast();
              },
              child: Text(knowMode ? 'עבור למצב קריאה' : 'עבר למצב סימון'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.all(16),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: nodeStates.keys.map(buildNodeButton).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

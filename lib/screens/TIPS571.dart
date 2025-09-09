import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(dir.path);
  await Hive.openBox('notes');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'שינונים ונהנים',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Arial',
      ),
      home: const Tips571(),
    );
  }
}

class Tips571 extends StatefulWidget {
  const Tips571({super.key});

  @override
  State<Tips571> createState() => _ShinnonCardListState();
}

class _ShinnonCardListState extends State<Tips571> {
  final Map<String, String> cardTexts = Map.fromIterables(
    List.generate(20, (i) => 'שינון ${i + 1}'),
    List.generate(20, (i) => 'זהו טקסט עבור שינון מספר ${i + 1}.\nכאן ניתן להוסיף תוכן מעניין או חשוב.')
  );

  void _openDrawingDialog(BuildContext context, String title) {
    final SignatureController controller = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
    );

    final box = Hive.box('notes');
    final existingData = box.get(title);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("הערה אישית ל־$title", textDirection: TextDirection.rtl),
          content: SizedBox(
            width: 300,
            height: 400,
            child: Signature(
              controller: controller,
              backgroundColor: Colors.white,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => controller.clear(),
              child: const Text("נקה"),
            ),
            TextButton(
              onPressed: () async {
                if (!controller.isEmpty) {
                  final data = await controller.toPngBytes();
                  if (data != null) {
                    box.put(title, data);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('ההערה נשמרה בהצלחה!')),
                      );
                    }
                  }
                }
                Navigator.pop(context);
              },
              child: const Text("שמור"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("סגור"),
            ),
          ],
        );
      },
    );
  }

  void _viewSavedDrawing(BuildContext context, String title) {
    final box = Hive.box('notes');
    final data = box.get(title);

    if (data == null || data is! Uint8List) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('אין הערה שמורה לשינון זה.')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("ההערה שלך ל־$title", textDirection: TextDirection.rtl),
          content: Image.memory(data),
          actions: [
            TextButton(
              child: const Text("סגור"),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double cardHeight = MediaQuery.of(context).size.height * 0.25;

    return Scaffold(
      appBar: AppBar(
        title: const Text('שינונים ונהנים', textDirection: TextDirection.rtl),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: cardTexts.length,
        itemBuilder: (context, index) {
          final title = cardTexts.keys.elementAt(index);
          final text = cardTexts[title] ?? '';

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                height: cardHeight,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          text,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OutlinedButton.icon(
                          icon: const Icon(Icons.visibility),
                          label: const Text('הצג הערה'),
                          onPressed: () => _viewSavedDrawing(context, title),
                        ),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.edit),
                          label: const Text('הוסף / ערוך הערה'),
                          onPressed: () => _openDrawingDialog(context, title),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

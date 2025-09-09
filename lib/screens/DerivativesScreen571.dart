import 'package:flutter/material.dart';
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
    return const MaterialApp(
      home: DerivativesScreen571(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DerivativesScreen571 extends StatefulWidget {
  const DerivativesScreen571({super.key});

  @override
  State<DerivativesScreen571> createState() => _DerivativesScreen571State();
}

class _DerivativesScreen571State extends State<DerivativesScreen571> {
  final Box box = Hive.box('notes');

  bool closedMode = false;
  String? openButton;

  Map<String, int> buttonStates = {};

  final Map<String, String> buttonsContent = {
    '0=‘(n)': '''נגזרת של מספר קבוע = 0. תמידדדד!!! זהו חוק קבוע. 
נסמן n מספר קבוע -                                         0=‘(n)
לפיכך: הנגזרת של המספר 1 שתיכתב ככה ‘1 תהיה 0.
בדומה לכך גם הנגזרת של 100000: ‘100000 = 0.
וכך גם לכל שאר המספרים. ''',
    '(x)n = nxn-1': ''' נגזרת של x בחזקת מספר n:                            
x - משתנה, כמו שהכרתם עד עכשיו
n- מספר רגיל, כמו שהכרתם עד עכשיו. כגון: 1,2,100,20000
(x)n = nxn-1
לפיכך:
x3 = 3x2
''',
    'כפתור 3': 'טקסט נוסף לכפתור 3',
    'כפתור 4': 'הסבר על כפתור 4',
    'כפתור 5': 'עוד טקסט לכפתור 5',
    'כפתור 6': 'טקסט לכפתור 6',
    'כפתור 7': 'טקסט לכפתור 7',
    'כפתור 8': 'טקסט לכפתור 8',
    'כפתור 9': 'טקסט לכפתור 9',
    'כפתור 10': 'טקסט לכפתור 10',
  };

  @override
  void initState() {
    super.initState();
    loadStates();
  }

  void loadStates() {
    setState(() {
      closedMode = box.get('closedMode', defaultValue: false);
      for (var key in buttonsContent.keys) {
        buttonStates[key] = box.get('buttonState_$key', defaultValue: 0);
      }
    });
  }

  void saveClosedMode(bool val) {
    box.put('closedMode', val);
    setState(() {
      closedMode = val;
    });
  }

  void saveButtonState(String key, int val) {
    box.put('buttonState_$key', val);
    setState(() {
      buttonStates[key] = val;
    });
  }

  void onButtonPressed(String key) {
    if (!closedMode) {
      setState(() {
        openButton = (openButton == key) ? null : key;
      });
    } else {
      int current = buttonStates[key] ?? 0;
      int next = (current + 1) % 3;
      saveButtonState(key, next);
      showToast(
          'כפתור "$key" סומן בצבע: ${next == 1 ? 'ירוק' : next == 2 ? 'אדום' : 'רגיל'}');
    }
  }

  void showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Color? getButtonColor(String key) {
    switch (buttonStates[key]) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.red;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          toolbarHeight: 80,
          flexibleSpace: SafeArea(
            child: Stack(
              children: const [
                Positioned(
                  top: 10,
                  right: 16,
                  child: Text('בס"ד', style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  saveClosedMode(!closedMode);
                  showToast(
                      'מצב סגור/לא סגור: ${!closedMode ? "סגור" : "לא סגור"}');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: closedMode ? Colors.green : null,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  closedMode ? 'סגור' : 'לא סגור',
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),

              // טקסט קבוע לפני הכפתורים
              const Text(
'''נגזרות ← 
במהלך פתרון השאלות מסוג זה תצטרכו בהיכרח לגזור פונקציה.
גזירת פונקציה היא פעולה מתמטית, כמו כפל, חיבור, חיסור, חילוק ועוד פעולות מוכרות, גם הנגזרת היא פעולה שמבצעים על ביטוי או ערך. 
גזירת פונקציה אחת תיצור לנו פונקציה חדשה שתיקרא פונקצית הנגזרת.
אם נגזור את f(x) אז הנגזרת הראשונה שלה תיקרא f’(x).
נוסחאות הגזירה ודוגמאות:''',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: buttonsContent.keys.map((key) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ElevatedButton(
                              onPressed: () => onButtonPressed(key),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: getButtonColor(key),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: Text(
                                key,
                                style: const TextStyle(fontSize: 18),
                              ),
                            ),
                            if (openButton == key && !closedMode)
                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text(
                                  buttonsContent[key]!,
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.black87),
                                ),
                              ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

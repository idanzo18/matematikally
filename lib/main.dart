import 'package:flutter/material.dart';
import 'package:matematikally/screens/LearningOptimizationScreen.dart';
import 'package:matematikally/screens/Sheelon571Homepage.dart';
import 'package:matematikally/screens/Sheelon572Homepage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:math';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final appDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDir.path);

  // פותח את הקופסה עבור שמירת סטייט
  await Hive.openBox('notes');
  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'מתמטיקלי!',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GoLearnStyledHome(),
    );
  }
}

class GoLearnStyledHome extends StatelessWidget {
  const GoLearnStyledHome({super.key});

  final String backgroundText = '''            בס"ד

ברוכים הבאים לאפליקציית מתמטיקלי!
כאן תמצאו סיכומים לשאלון 571 ולשאלון 572.

אם מצאתם טעות, נשמח שתעדכנו אותנו.
בהצלחה בלמידה!
מתמטיקלי הוא פרוייקט שנועד על מנת לצמצם פערים לימודיים בחברה ולשפר את השוויוניות בין תלמידים הניגשים לבחינות הבגרות במתמטיקה מדי שנה. 
במתמטיקלי תוכלו למצוא סיכומים רשמיים ומדוייקים, התואמים את תכנית הלימודים, לכל נושא/תת נושא שנכלל בבחינת הבגרות במתמטיקה.
כמו כן השימוש באפליקציה הוא לצורכי למידה בלבד, והוא חינמי לחלוטין. 
התנסו באפליקציה ושלחו לחברים שצריכים חידוד קטנטן נוסף במתמיטיקה על מנת להצליח בבחינה.
''';

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height - media.padding.top - media.padding.bottom;

    final baseFontSize = 14.0;
    final widthFactor = screenWidth / 400;
    final heightFactor = screenHeight / 800;

    final double computedFontSize = baseFontSize * (widthFactor + heightFactor) / 2;

    final double examFontSize = computedFontSize < 12.0
        ? 12.0
        : (computedFontSize > 18.0 ? 18.0 : computedFontSize);

    final buttonsWidth = screenWidth * 0.35;
    final examWidth = screenWidth * 0.6;
    final buttonFontSize = examFontSize - 2;

    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 60,
              child: Container(
                color: Colors.blue.shade200,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'מתמטיקלי!',
                        style: TextStyle(
                          fontSize: examFontSize + 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'בס"ד',
                        style: TextStyle(
                          fontSize: examFontSize,
                          fontWeight: FontWeight.w600,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 60,
              bottom: 0,
              width: buttonsWidth,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildButton(context, "שאלון 571", const Sheelon571Homepage(), fontSize: buttonFontSize),
                    const SizedBox(height: 12),
                    _buildButton(context, "שאלון 572", const Sheelon572Homepage(), fontSize: buttonFontSize),
                    const SizedBox(height: 12),
                    _buildButton(context, "שיפור הליך הלמידה", const LearningOptimizationScreen(), fontSize: buttonFontSize),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 0,
              top: (screenHeight - (screenHeight * 0.7)) / 2 + 60,
              width: examWidth,
              height: screenHeight * 0.7,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade400, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "שאלון 571",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: examFontSize + 6,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Text(
                          backgroundText,
                          textAlign: TextAlign.right,
                          style: TextStyle(fontSize: examFontSize, height: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ReportErrorScreen()),
                        );
                      },
                      child: Text(
                        "דיווח על טעות",
                        style: TextStyle(fontSize: examFontSize),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String title, Widget destination, {double fontSize = 14}) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destination),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.blue[800],
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
      ),
      child: Text(
        title,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class ReportErrorScreen extends StatelessWidget {
  const ReportErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("דיווח על טעות")),
      body: const Center(child: Text("כאן תוכל לדווח על טעות")),
    );
  }
}

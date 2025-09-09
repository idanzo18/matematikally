import 'package:flutter/material.dart';
import 'package:matematikally/screens/Chapter1571.dart';
import 'package:matematikally/screens/Chapter2571.dart';
import 'package:matematikally/screens/Chapter3571.dart';
import 'package:matematikally/screens/Chapter4571.dart';
import 'package:matematikally/screens/TIPS571.dart';

class Sheelon571Homepage extends StatelessWidget {
  const Sheelon571Homepage({super.key});

  final String examText = '''בס”ד
שאלון 571:
זהו השאלון הראשון מבין שניים ברמת 5 יחידות לימוד.
בשאלון זה אופן קבלת הציון הסופי הוא כדלהלן: 50% ציון בחינה, 50% ציון מגן.
שאלון זה מהווה 60% מהציון הסופי שלכם בתעודת הבגרות.
שאלון זה מורכב מארבעה פרקים המורכבים כל אחד מהנושאים הבאים:

פרק ראשון: שאלות קצרות - שאלה אחת בת 4 סעיפים. עונים על 3.
פרק שני: אינדוקציה, סדרות והסתברות - עונים על שאלה אחת מתוך שתיים.
פרק שלישי: גיאומטריה וטריגונומטריה במישור - עונים על שאלה אחת מתוך שתיים.
פרק רביעי: חשבון דיפרנציאלי ואינטגרלי - 2 מתוך 3 שאלות.

סה״כ: 5 שאלות, כל אחת 20 נקודות.''';

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height - media.padding.top - media.padding.bottom;

    final baseFontSize = 14.0;
    final widthFactor = screenWidth / 400;
    final heightFactor = screenHeight / 800;
    final double computedFontSize = baseFontSize * (widthFactor + heightFactor) / 2;

    final double examFontSize = computedFontSize.clamp(12.0, 18.0);
    final buttonsWidth = screenWidth * 0.35;
    final examWidth = screenWidth * 0.6;

    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: SafeArea(
        child: Stack(
          children: [
            // כותרת עליונה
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
                        'בס״ד',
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

            // כפתורים משמאל
            Positioned(
              left: 0,
              top: 60,
              bottom: 0,
              width: buttonsWidth,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildButton(context, "פרק ראשון", const Chapter1571(), fontSize: examFontSize - 2),
                    const SizedBox(height: 12),
                    _buildButton(context, "פרק שני", const Chapter2571(), fontSize: examFontSize - 2),
                    const SizedBox(height: 12),
                    _buildButton(context, "פרק שלישי", const Chapter3571(), fontSize: examFontSize - 2),
                    const SizedBox(height: 12),
                    _buildButton(context, "פרק רביעי", const Chapter4571(), fontSize: examFontSize - 2),
                    const SizedBox(height: 12),
                    _buildButton(context, "שינונים ונהנים", const Tips571(), fontSize: examFontSize - 2),
                  ],
                ),
              ),
            ),

            // דף מידע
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
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "מבנה שאלון 571",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: examFontSize + 6,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          examText,
                          textAlign: TextAlign.right,
                          style: TextStyle(fontSize: examFontSize, height: 1.5),
                        ),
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
      ),
    );
  }
}

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:matematikally/screens/TimeManagementScreen.dart';

class WhyIFailScreen extends StatelessWidget {
  const WhyIFailScreen({super.key});

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('למה אני לא מצליח במבחן?!')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'בס״ד',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 24),
            RichText(
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              text: TextSpan(
                style: const TextStyle(fontSize: 18, color: Colors.black),
                children: [
                  const TextSpan(
                    text:
                        'יש המון סיבות למדוע תלמידים מצליחים לפתור תרגילים בבית ובמבחן... פחות הולך להם. אחת הסיבות היא ',
                  ),
                  TextSpan(
                    text: 'עמידה בזמנים',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => _navigate(context, const TimeManagementScreen()),
                  ),
                  const TextSpan(
                    text:
                        '. מעבר לכך, תלמידים נוטים לפעמים להתבלבל בין ',
                  ),
                  TextSpan(
                    text: 'קריאה שקטה',
                    style: TextStyle(
                      color: Colors.green[700],
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => _navigate(context, const TimeManagementScreen()),
                  ),
                  const TextSpan(text: ', '),
                  TextSpan(
                    text: 'פירוק בעיה',
                    style: TextStyle(
                      color: Colors.orange[800],
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => _navigate(context, const TimeManagementScreen()),
                  ),
                  const TextSpan(text: ', ו-'),
                  TextSpan(
                    text: 'ניהול לחץ',
                    style: TextStyle(
                      color: Colors.red[700],
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => _navigate(context, const TimeManagementScreen()),
                  ),
                  const TextSpan(
                    text:
                        '. בנוסף, לפעמים יש פשוט בעיה של הבנה בסיסית או מה שנקרא ',
                  ),
                  TextSpan(
                    text: 'שינון עיוור',
                    style: TextStyle(
                      color: Colors.purple[700],
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => _navigate(context, const TimeManagementScreen()),
                  ),
                  const TextSpan(
                    text: '. לכן חשוב מאוד לזהות את הגורם האישי שמשפיע עליך ולדעת איך להתמודד איתו.\n\n',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

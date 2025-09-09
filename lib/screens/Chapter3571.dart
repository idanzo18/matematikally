import 'package:flutter/material.dart';
import 'package:matematikally/screens/GeometryScreen571.dart';
import 'GeometryScreen571.dart' hide GeometryScreen571;
import 'TrigonometryScreen571.dart';

class Chapter3571 extends StatefulWidget {
  const Chapter3571({super.key});

  @override
  State<Chapter3571> createState() => _Chapter3571State();
}

class _Chapter3571State extends State<Chapter3571> {
  final List<String> expandableTitles = [
    'טכניקות פתרון מומלצות',
    'המלצות לאופן כתיבת הפתרון',
    'אסטרטגיית מענה מומלצת',
  ];

  final List<List<Widget>> expandableContents = [
    [ // טכניקות פתרון מומלצות
      const Text(
        'הזנת משתנים בשרטוט:',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      SizedBox(height: 12),
      const Text(
        'גם בגיאומטריה וגם בטריגונומטריה אוהבים לתת נתונים כמו:\n'
        'אורך הצלע AB גדול פי 2 מאורך הצלע AD.\n'
        'ראשית נבין את הפירוש המתמטי של הביטוי:\n'
        'AB = 2AD.',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
      SizedBox(height: 12),
      Image.asset('assets/images/TECHNIQUESCHAPTER31571.png'), // תמונה 1
      SizedBox(height: 12),
      const Text(
        'עכשיו נציב בשרטוט:',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
      SizedBox(height: 12),
      Image.asset('assets/images/TECHNIQUESCHAPTER31571.png'), // תמונה 2
      SizedBox(height: 12),
      const Text(
        'הכנסת משתנים משלנו על נתון שוויוני:',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      SizedBox(height: 12),
      const Text(
        'דוגמה 1:\nנתון: AB = AC.\nאנחנו נסמן:',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
      SizedBox(height: 12),
      Image.asset('assets/images/TECHNIQUESCHAPTER31573.png'), // תמונה 3
      SizedBox(height: 12),
      const Text(
        'דוגמה 2:\nנתון: ∠ABC = ∠ACB\nאנחנו נסמן:',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
      SizedBox(height: 12),
      Image.asset('assets/images/TECHNIQUESCHAPTER31572.png'), // תמונה 4
      SizedBox(height: 12),
      const Text(
        'אולי זה נראה לכם רגיל ולא מועיל במיוחד, אבל תתפלאו – הוויזואליות והגרפיות היא הפתרון ברוב הפעמים לחלק לא מבוטל של תרגילים בגיאומטריה ובטריגונומטריה.',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
    ],
    [
      const Text(
        '''דרך א’: טבלת “טענה נימוק”:
                           טענה                                    נימוק
משולש ABC הוא שווה שוקיים                     נתון    

דרך ב’: “ טענה מתחת לנימוק”  
כותבים את הטענה שלנו ומתחתיה את הנימוק. 
לדוגמה: אם נתון שמשולש ABC הוא ישר זווית נרשום זאת כך:
משולש ABC הוא שווה שוקיים
                                       (נתון)
חשוב לציין שאין הבדל בין הדרכים ושתיהן קבילות. ההבדל הוא האופן הפיזי שבו הפתרון נרשם ואין זה משפיע על הפתרון או על הניקוד כלל. זה לגמרי נתון לבחירכם האישית.''',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
    ],
    [
      const Text(
        '''שלב א’:
שרטוט והצבת נתונים על השרטוט הנתון - נסמן במרקרים/עטים בצבעים שונים וכדומה את כל הנתונים שנתנו לנו על התרגיל. ניתן לעשות זאת על הטופס עצמו או לשרטט במחברת הבחינה שרטוט משלנו שדומה לשרטוט הנתון.
שלב ב’:
בטבלה זו נתחיל תמיד בכתיבת הנתונים בתרגיל. על כל נתון מפורש בתרגיל, נכתוב אותו בטענה לדוגמה :”משולש ABC הוא שווה שוקיים” ומול טענה זו, בחלק של הנימוק נכתוב “נתון”. כך נתחיל את הפתרון.
שלב ג’: 
נחזור לשרטוט עם הסימונים שלנו. כעת נסיק מהנתונים הקיימים את כל המסקנות הנוספות שאפשר להסיק על השרטוט. על כל מסקנה שניתנת להסקה, נסמנה בשרטוט ובמקביל נרשום אותה בטבלת “טענה נימוק” שלנו. מומלץ אחרי מציאת כל מסקנה לרשום אותה בטבלה כדי שלא תשכחו בטעות חלק מהמסקנות ותשתמשו בדברים שלא הוכחתם.
שלב ד’:
חתירה להוכחת הטענה המבוקשת - כעת כשהכנו את השטח, ננסה להוכיח את הטענה המבוקשת בסעיף על פי הדרכים שלמדתם בכיתה ועל פי דרכים נוספות שנמצאות באפליקציה.''',
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 16),
      ),
    ],
  ];

  List<bool> isExpandedList = List.generate(3, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('פרק ראשון')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 12, right: 16),
            child: Text(
              'בס”ד',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    '''שאלון 571: פרק שלישי: גיאומטריה וטריגונומטריה במישור.
בפרק זה עליכם לענות על שאלה אחת בלבד מתוך השאלות 4 ו 5.
קונספט
בפרק זה הינכם נדרשים להשתמש בנתונים ובמשפטים מתוך רשימת המשפטים המעודכנת על ידי משרד החינוך על מנת להוכיח את הטענות שתתבקשו להוכיח בתרגילים.''',
                    style: TextStyle(fontSize: 18),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const GeometryScreen571()),
                      );
                    },
                    child: const Text('גיאומטריה'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TrigonometryScreen571()),
                      );
                    },
                    child: const Text('טריגונומטריה'),
                  ),
                  const SizedBox(height: 32),
                  ...List.generate(expandableTitles.length, (index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isExpandedList[index] = !isExpandedList[index];
                            });
                          },
                          child: Text(expandableTitles[index]),
                        ),
                        AnimatedCrossFade(
                          firstChild: Container(),
                          secondChild: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: expandableContents[index],
                            ),
                          ),
                          crossFadeState: isExpandedList[index]
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                          duration: const Duration(milliseconds: 300),
                        ),
                      ],
                    );
                  }),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

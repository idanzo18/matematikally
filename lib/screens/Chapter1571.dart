import 'package:flutter/material.dart';

class Chapter1571 extends StatelessWidget {
  const Chapter1571({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, Widget> topicContent = {
      'אינדוקציה': const Text(
        'תוכן בנושא אינדוקציה יוזן כאן.',
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
      ),
      'אינטגרלים': Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: const [
          Text(
            'בסעיפים של השאלות הקצרות, תתבקשו לרוב לחשב אינטגרל מסויים ולהיעזר בתכונה שהאינטגרל הוא הפעולה ההופכית לנגזרת',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'אינטגרל של נגזרת, מחזיר את הפונקציה צעד אחד אחורה - כלומר ללפני הגזירה.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'נוסחה:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Image(image: AssetImage('assets/images/integral1571.png')),
          SizedBox(height: 16),
          Text(
            'לכן כאן אנחנו מחזירים צעד אחד אחורה מf’(x) זה יחזור ל f(x).\n'
            'אם היינו עושים אינטגרל כזה לf’’(x) זה היה חוזר צעד אחד אחורה לf’(x). \n'
            'וכן הלאה.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'נוסחת חישוב אינטגרל מסויים לחישוב שטח של פונקציה עם הצירים בתחום בין a ל b כאשר תמיד a המספר הקטן וb המספר הגדול.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'נוסחה:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Image(image: AssetImage('assets/images/integral2571.png')),
          SizedBox(height: 16),
          Text(
            'כיצד נזכור? a למטה הרי וb למעלה בנוסחה לכן, קטן למטה, גדול למעלה.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'פונקציה צוברת שטח:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          SizedBox(height: 16),
          Text(
            'פונקציה שמוגדרת כאינטגרל של פונקציה אחרת:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Image(image: AssetImage('assets/images/integral3571.png')),
          SizedBox(height: 16),
          Text(
            'כאן צריך לזכור:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'נקודות קיצון של g(x) הן נקודות חיתוך של f(x) שבמעבר דרכן הפונקציה משנה את סימנה - \n'
            'אם מחיובי לשלילי - נקודת קיצון מקסימום.\n'
            'אם משלילי לחיובי - נקודת קיצון מינימום.\n\n'
            'נקודות פיתול של g(x) הן נקודות חיתוך של f(x) שבמעבר דרכן הפונקציה לא משנה את סימנה.\n\n'
            'תחום עלייה של g(x) הוא תחום שבו f(x) חיובית.\n'
            'תחום ירידה של g(x) הוא תחום שבו f(x) שלילית.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'הסבר מתמטי:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Image(image: AssetImage('assets/images/integral4571.png')),
          SizedBox(height: 16),
          Text(
            'בדרך כלל שואלים:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'חשב את השטח המוגבל על ידי גרף פונקציה f’(x) והצירים בתחום בין X=3 לX=5. '
            '(המספרים הם לצורך ההדגמה בלבד.) '
            'לשם כך תמיד נשתמש בנוסחה הזאת:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'כי היא אומרת לנו ששטח של נגזרת ראשונה ניתן לחשב על ידי הצבת ערכי הפונקציה המקורית בתחום זה.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'נותנים גרף של פונקציה f(x) ורוצים שנקבע נקודות קיצון וסוגן או תחומי עלייה וירידה של פונקציה g(x) שמקיימת את הנוסחה:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 8),
          Image(image: AssetImage('assets/images/integral3571.png')),
          SizedBox(height: 16),
          Text(
            'לכן ניעזר בתכונות של נקודה 3 שציינתי.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
      'קשר בין פונקציה לנגזרתה': Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: const [
          Text(
            'קשר בין פונקציה לנגזרתה:\n\n'
            'חוזר בהמון מועדים, הן בשאלות הקצרות והן כסעיפים בשאלות 6-8!\n\n'
            'נתונים 3 גרפים ועליכם לקבוע איזה מהם מתאר כל אחת מהפונקציות: f’’(x), f’(x), f(x).\n\n'
            'מפשטים לפתרון:\n\n'
            'תמיד נשתמש ב:\n\n'
            'בתחום שבו f(x) קעורה כלפי מעלה ← f’(x) עולה ← f’’(x) חיובית\n'
            'בתחום שבו f(x) קעורה כלפי מטה ← f’(x) יורדת ← f’’(x) שלילית\n'
            'באותו ערך X של נקודת פיתול של f(x) ← יש נקודת קיצון ל־f’(x) ← יש נקודת חיתוך עם ציר איקס ל־f’’(x)\n\n'
            'איך נפתור?\n\n'
            'עוברים תכונה תכונה משלושת התכונות הנ"ל.\n\n'
            'עוברים גרף גרף ומחפשים - תחום שבו אחד הגרפים עולה.\n'
            'באותו תחום גרף אחר יהיה חיובי.\n'
            'באותו תחום גרף אחר יהיה קעור כלפי מעלה.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Image(image: AssetImage('assets/images/sheelotkzarotfunctionandnigzeretchapter1an.png')),
          SizedBox(height: 12),
          Text(
            'ניעזר ב־3 המשפטים שאמרנו שחייב ללמוד בעל פה!! ונסמן תחומים:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Image(image: AssetImage('assets/images/sheelotkzarotfunctionandnigzeretchapter1an.png')),
          SizedBox(height: 12),
          Text(
            'לכן הפתרון הוא:',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 12),
          Image(image: AssetImage('assets/images/sheelotkzarotfunctionandnigzeretchapter1rishona.png')),
        ],
      ),
      'חקירה איכותנית של פונקציה ': const Text(
        '''
פונקציית מכפלה:
מפורט:
f(x) = (x-1)(x+3)(x-9)(x+8)2
כיצד ניתן לשרטט גרף של פונקציה כנ”ל מבלי לפתוח את הסוגריים, ולגזור ולמצוא נקודות קיצון אם יש כאלו?
השלבים:
שלב 1: מסמנים חזקות לכל ביטוי:
אם לא כתוב כלום בחזקת הביטוי -  הוא בחזקת אחד.
בדוגמה שלנו:
f(x) = (x-1)1(x+3)1(x-9)1(x+8)2
שלב 2: נקודות חיתוך עם ציר X.
כידוע במציאת נקודות חיתוך עם ציר X מציבים f(x)=0.
לכן נפתור:
(x-1)(x+3)(x-9)(x+8)2 = 0
כידוע- כשיש לנו מכפלה של כמה גורמים זה בזה ששווה ל0, נפתור כך: כאילו כל אחד מהגורמים היה שווה ל0. 
מדוע?
כי מספיק שאחד מהם יהיה שווה ל0, אז כל המכפלה תהיה שווה ל0. לכן:
(x-1) = 0         →            x-1=0           →            x=1
(x+3) = 0         →            x+3=0           →            x=-3 
(x-9) = 0         →            x-9=0           →            x=9
(x+8)2 = 0         →            x+8=0           →            x=-8
כעת אנו יודעים שנקודות החיתוך עם ציר X של הפונקציה הן:
(1,0),-3,0),(9,0),(-8,0)
שלב 3: שרטוט סקיצה:
נשים את הערכים שיצאו לנו על ציר האיקס:



שלב 4: בדיקה מאיפה מתחילים מלמעלה או מלמטה?!
כעת נברר איפה הפונקציה מתחילה ומכאן הכול יהיה הרבה יותר פשוט.
במתמטיקה מתחילים משמאל! לכן ניקח ערך משמאל לנקודה השמאלית ביותר ומציבים בפונקציה במקום איקס את הערך שבחרנו:
 אם יצא מספר חיובי - נתחיל משמאל מלמעלה ללמטה. אם יצא מספר שלילי - נתחיל משמאל מלמטה למעלה.
שלב 5: ממשיכים את הקו העקום של הפונקציה כמו נחש בין נקודות החיתוך עם ציר האיקס. בהתאם לחזקות שכתבנו לכל ביטוי:
 אם החזקה זוגית - נישאר באותו כיוון במעבר דרך נקודת החיתוך הזו עם ציר האיקס.
 אם החזקה אי זוגית - נחתוך את ציר איקס בנקודה זו לחצי השני שלו.














מקוצר:
שלב 1: מזהים וכותבים חזקות של כל ביטוי.
שלב 2: מוצאים נקודות חיתוך עם ציר איקס:  f’(x)=0.
שלב 3: מציבים את ערכי האיקס שיצאו לנו על ציר האיקס.
שלב 4: במתמטיקה מתחילים משמאל! לכן ניקח ערך משמאל לנקודה השמאלית ביותר ומציבים בפונקציה במקום איקס את הערך שבחרנו:
 אם יצא מספר חיובי - נתחיל משמאל מלמעלה ללמטה. אם יצא מספר שלילי - נתחיל משמאל מלמטה למעלה.
שלב 5: ממשיכים את הקו העקום של הפונקציה כמו נחש בין נקודות החיתוך עם ציר האיקס. בהתאם לחזקות שכתבנו לכל ביטוי:
 אם החזקה זוגית - נישאר באותו כיוון במעבר דרך נקודת החיתוך הזו עם ציר האיקס.
 אם החזקה אי זוגית - נחתוך את ציר איקס בנקודה זו לחצי השני שלו.



''',
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
      ),
    };

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
       appBar: AppBar(
  title: const Directionality(
    textDirection: TextDirection.rtl,
    child: Text('פרק ראשון'),
  ),
  centerTitle: true,
  backgroundColor: Colors.deepPurple,
),

        body: Scrollbar(
          thumbVisibility: true,
          trackVisibility: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'בס״ד',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 20),
                const Text(
                  '''שאלון 571: פרק ראשון: שאלות קצרות

בפרק זה עליכם לבחור 3 סעיפים מתוך ארבעת הסעיפים א’ ב’ ג’ ד’, ולענות עליהם.

קונספט: בפרק זה אינכם נדרשים בפתרון רב שלבי של השאלות, השאלות הללו בנויות באופן כזה שניתן לפתורן בכמה צעדים פשוטים כך שכל סעיף נשען על עיקרון מתמטי ספציפי, ברגע שתזהו אותו - הפתרון יהיה מהיר ופשוט.''',
                  style: TextStyle(fontSize: 18, height: 1.4),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 30),
                ...topicContent.entries.map((entry) {
                  return Card(
  color: Colors.deepPurple.shade50,
  elevation: 3,
  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
                    child: ExpansionTile(
  tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
  title: Align(
    alignment: Alignment.centerRight,
    child: Text(
      entry.key,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 20,
        color: Colors.deepPurple.shade900,
      ),
    ),
  ),
  iconColor: Colors.deepPurple,
  collapsedIconColor: Colors.deepPurple.shade700,
  childrenPadding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
  children: [
    Container(
      alignment: Alignment.centerRight,
      child: entry.value,
    ),
  ],
),

                  );
                }).toList(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

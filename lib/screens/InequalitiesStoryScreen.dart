import 'package:flutter/material.dart';

class InequalitiesStoryScreen extends StatelessWidget {
  final String headerText;
  final List<_InequalityButtonData> buttons;

  const InequalitiesStoryScreen({
    super.key,
    this.headerText = '''
ישנם שני סוגים עיקריים של אי שוויונים:

1. **אי שוויון עם פתרון כתחום < > ≥ ≤(לדוגמה: x > 5 או x < 2)**  
2. **אי שוויון מסוג "שונה מ-" (≠)**

### איך פותרים אי שוויון?

- **שלב 1 – העברת אגפים:**  
  נעביר איברים כך שבצד אחד יהיו המשתנים (x) ובצד השני מספרים.

- **שלב 2 – כינוס איברים דומים:**  
  נחבר את כל המספרים יחד ואת כל האיברים עם x יחד.

- **שלב 3 – בידוד x:**  
  נחלק את שני אגפי האי שוויון במקדם של x.  
  ⚠️ *אם מחלקים או כופלים במספר שלילי – הופכים את סימן האי שוויון!*

- **שלב 4 – ניתוח גרפי (אם צריך):**  
  באי שוויון ריבועי לדוגמה, נצטרך להשתמש בשרטוט סקיצה כדי להבין מתי הפונקציה חיובית או שלילית.

- **שלב 5 – כתיבת פתרון:**  
  כותבים את הפתרון כתחום.  
  לדוגמה: x > 5 – מתאר את כל ה-x-ים שגדולים מ-5.
''',
    this.buttons = const [
      _InequalityButtonData(
        title: 'אי שוויון ליניארי',
        explanation: '''
אי שוויון ליניארי הוא מהסוג הפשוט ביותר – רק x (בלי חזקות).

**דוגמה:**
8x - 4 > 8  
8x > 12  
x > 1.5

**כלל חשוב:**  
אם חילקנו או כפלנו במספר שלילי – **הופכים את הסימן** של האי שוויון!
''',
      ),
      _InequalityButtonData(
        title: 'אי שוויון ריבועי',
        explanation: '''
אי שוויון ריבועי כולל את x בחזקת 2.

**זכור:**
- x² → פרבולה חיובית (מחייכת)
- -x² → פרבולה שלילית (עצובה)

בודקים מתי הביטוי גדול מ-0 או קטן מ-0 בהתאם לצורת הפרבולה.
''',
      ),
      _InequalityButtonData(
        title: 'אי שוויון מכפלתי',
        explanation: '''
אי שוויון כזה כולל מכפלה של כמה גורמים, לדוגמה:

(x - 9)^2 (x + 8)^5 (x - 5) < 0

**שלבים לפתרון:**

1. **העברת אגפים** – לסדר כך שצד אחד שווה ל-0.
2. **מציאת שורשים** – מציבים כל גורם = 0:
   - x - 9 = 0 → x = 9
   - x + 8 = 0 → x = -8
   - x - 5 = 0 → x = 5

3. **סקיצה על ציר X** – מסמנים את השורשים.
   - עיגול **מלא** אם יש "="
   - עיגול **ריק** אם אין "="

4. **"הנחש"** – נתחיל מהצד הימני העליון ונבדוק בכל תחום את הסימן.

5. **סיכום תחומים:**  
   מסמנים מתי הביטוי קטן מ-0 או גדול מ-0 לפי הסימן באי שוויון.
''',
      ),
      _InequalityButtonData(
        title: 'אי שוויון עם ערך מוחלט',
        explanation: '''
כאשר יש ערך מוחלט בתוך אי שוויון, נפתור לפי שני מצבים:

**אם:** |ביטוי| < a  
⇒ פותרים שני אי שוויונים:  
- ביטוי < a  
- ביטוי > -a  

**אם:** |ביטוי| > a  
⇒ פותרים שני אי שוויונים:  
- ביטוי > a  
- ביטוי < -a
''',
      ),
    ],
  });

  void _showExplanationDialog(
      BuildContext context, String title, String explanation) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          title,
          textAlign: TextAlign.right,
        ),
        content: SingleChildScrollView(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              explanation,
              style: const TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.right,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('סגור'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('אי שוויונים'),
          backgroundColor: Colors.deepPurple,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.deepPurpleAccent),
                ),
                child: Text(
                  headerText,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.6,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              const SizedBox(height: 30),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: buttons.map((btn) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      backgroundColor: Colors.deepPurpleAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: () => _showExplanationDialog(
                        context, btn.title, btn.explanation),
                    child: Text(
                      btn.title,
                      textAlign: TextAlign.center,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 40),

              // 🟨 טקסט קבוע במקום שדה טקסט
              const Text(
                '💡 טיפים חשובים:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 12),
              const Text(
                '''
''',
                style: TextStyle(fontSize: 16, height: 1.6),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

class _InequalityButtonData {
  final String title;
  final String explanation;

  const _InequalityButtonData({
    required this.title,
    required this.explanation,
  });
}

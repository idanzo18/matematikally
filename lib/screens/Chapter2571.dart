import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class Chapter2571 extends StatefulWidget {
  const Chapter2571({super.key});

  @override
  State<Chapter2571> createState() => _Chapter2571State();
}

class _Chapter2571State extends State<Chapter2571> {
  String selectedTopic = 'בחר נושא';
  bool knowsTopic = false;

  final Map<String, Map<String, Map<String, String>>> topicDetails = {
    'סדרה הנדסית': {
      'הגדרות': {
        'מהי סדרה הנדסית': '''
סדרה הנדסית היא סדרת מספרים שהאיבר הראשון בה הוא מספר השונה מ0 ושהמנה (תוצאת תרגיל חילוק) בין כל שני איברים סמוכים בה היא מספר קבוע ושונה מ-0 שנסמנו q.
מתמטית: 
\\[
\\frac{a_{n+1}}{a_{n}} =  q = קבוע
\\]
איך זה בא לידי ביטוי בתרגילים?
אם רוצים שנוכיח שסדרה היא הנדסית נהיה חייבים להוכיח שמתקיים בה:
\\[
\\frac{a_{n+1}}{a_{n}} =  q = קבוע
\\]
כלומר:
נמצא את הנוסחה לאיבר הכללי:
a_{n} = ...
בכל מקום בנוסחה שרשום n נציב במקומו n+1:
a_{n+1} = ...
נמצא את המנה:
\\[
\\frac{a_{n+1}}{a_{n}} =  q = קבוע
\\] 
ונוכיח שהיא מספר קבוע.
 בנוסחה הבאה אם נתון שסדרה היא הנדסית - נוכל להשתמש עבור כל שני איברים סמוכים בה:
\\[
a_{n+1} = a_n \\cdot q
\\]
או בזאת:
\\[
\\frac{a_{n+1}}{a_{n}} =  q 
\\] 
'''.replaceAll(r'\cdot', '.'),
        'תכונת כל 3 איברים סמוכים': '''
בסדרה הנדסית כל איבר בריבוע שווה למכפלת שני האיברים הסמוכים לו.
מתמטית:
\\[
a_n^2 = a_{n-1} \\cdot a_{n+1}
\\]
איך זה בא לידי ביטוי בתרגילים?
אם נתונים 3 איברים סמוכים בסדרה הנדסית תמיד נוכל לרשום בעבורם את המשוואה הבאה:
אם האיברים הם:
a_{n-1}, a_{n}, a_{n+1}

\\[
a_n^2 = a_{n-1} \\cdot a_{n+1}
\\]

או:
\\[
\\frac{a_{n-1}}{a_{n}} =  \\frac{a_{n+1}}{a_{n-1}}
\\]
'''.replaceAll(r'\cdot', '.'),
        'הגדרות חשובות שחוזרות על עצמם:': '''
את זה תצטרכו להוכיח בכל פעם שתרצו להשתמש בכל אחד מהמשפטים הבאים:

סדרת האיברים במקומות הזוגיים בכל סדרה הנדסית, גם היא מהווה סדרה הנדסית. המנה שלה היא q² והאיבר הראשון בה a₂.
איך נוכיח?

סדרת האיברים במקומות האי זוגיים בכל סדרה הנדסית, גם היא מהווה סדרה הנדסית. המנה שלה היא q² והאיבר הראשון בה a₁.
איך נוכיח?
''',
        'כל הנוסחאות שצריך להכיר ': 'נוסחה: \\[ S = \\frac{a}{1 - q}, \\quad אם \\quad |q| < 1 \\]',
      'סדרה בה מספר זוגי של איברים/ 2n איברים': '''מספר זוגי של איברים כגון 8/20 וכדומה מסומן במתמטיקה על ידי 2n. כי כל מספר שלם כפול 2 יתן מספר זוגי.
      לכן בסדרה בה מספר זוגי של איברים נסמן שיש 2n איברים.
      האיבר האחרון בה: \\[ a_{2n} \\]
      בסדרה כזו ישנם 2 איברים אמצעיים- שנמצאים באמצע הסדרה והם:
      \\[a_{n} ו: a_{n+1} \\]
      סכום סדרה כזאת:
      \\[ s_{n} = \\frac{a_{1} * q^n - 1}{q - 1} \\]  
      \\[ s_{2n} = \\frac{a_{1} * q^2n - 1}{q - 1} \\]  
      ''',
            'סדרה בה מספר אי זוגי של איברים/ 2n +1 איברים': '''

      'סדרה בה מספר זוגי של איברים/ 2n+1 איברים': ''
מספר זוגי של איברים כגון 9/21 וכדומה מסומן במתמטיקה על ידי 2n+1.ואם נוסיף למספר זוגי 1 תמיד יצא אי זוגי כי כל מספר שלם כפול 2 יתן מספר זוגי.
      לכן בסדרה בה מספר זוגי של איברים נסמן שיש 2n איברים.
      האיבר האחרון בה:\\[ a_{2n+1}\\]
בסדרה כזו יש איבר אמצעי אחד שהוא:     \\[a_{n+1}\\]
      סכום סדרה כזאת:
\\[ s_{n} = \\frac{a_{1} * q^n - 1}{q - 1} \\]  
            \\[ s_{2n+1} = \\frac{a_{1} * q^2n+1 - 1}{q - 1} \\]  '''

      },
      'סוגים': {
        'חיובית/אי שלילית': '''
סדרה שכל האיברים בה חיוביים.
איך נוכיח?
נראה ש- a_n > 0 עבור כל n
כלומר a₁ > 0 וגם q > 0
''',
        'שלילית/אי חיובית': '''
סדרה שכל האיברים שלה שליליים.
איך נוכיח?
נראה ש- a_n < 0 עבור כל n
כלומר a₁ < 0 וגם q > 0
''',
        'עולה': 'סדרה שבה כל איבר גדול מהאיבר הקודם לו.',
        'יורדת': 'סדרה שבה כל איבר קטן מהאיבר הקודם לו.',
        'עולה וחיובית': '''
כל האיברים שלה חיוביים וכל איבר גדול מהאיבר הקודם לו. במצב כזה חייב להתקיים q > 1 וגם a₁ > 0
לדוגמא: 2, 4, 8, 16... q=2 > 0, a₁=2 > 0
''',
        'יורדת ושלילית': '''
כל האיברים שלה שליליים וכל איבר קטן מהאיבר הקודם לו. במצב כזה חייב להתקיים q > 1 וגם a₁ < 0
לדוגמא: -2, -4, -8, -16... q=2 > 0, a₁=-2 < 0
''',
        'יורדת וחיובית': '''
כל האיברים שלה חיוביים וכל איבר קטן מהאיבר הקודם לו. במצב כזה חייב להתקיים 1 > q > 0 וגם a₁ > 0
''',
        'עולה ושלילית': '''
כל האיברים שלה שליליים וכל איבר עולה לעומת הקודם. במצב כזה חייב להתקיים 0 < q < 1 וגם a₁ < 0
''',
        'מתכנסת': '',
        'לא חיובית ולא שלילית / לא עולה ולא יורדת': 'נוכיח שמתקיים a1 \\[\\neq]\\ 0 וגם q < 0 ',
      },

'סדרות חדשות נפוצות': {
  'סדרת האיברים במקומות הזוגיים בסדרה הנדסית': '''
סדרת האיברים במקומות האי זוגיים בכל - גם היא מהווה סדרה הנדסית.
 המנה שלה היא q^2 והאיבר הראשון בה a2
 הוכחה שהסדרה החדשה הנדסית:

 האיבר הכללי בה:
b_{n} = a_{n}
 האיבר הבא בה יקפוץ ב2 מהמיקום הנוכחי לכן:
 b_{n+1} = a_{n+2}

 בסדרה ההנדסית a_{n}:
 a_{n} = a_{1}q^n-1
 b_{n} =  a_{n} = a_{1}q^n-1
b_{n+1} =  a_{n+2} = a_{1}q^n+2-1
b_{n+1} =  a_{1}q^n+1 
מנת הסדרה החדשה:
 q = \\frac{ b_{n+1}}{ b_{n}} 
 q = \\frac{ a_{n+2}}{ a_{n}} 
 q = \\frac{a_{1}q^n+1}{a_{1}q^n-1}
 q = q^n+1-(n-1) = q^n-n+1+1 
 q_{b} = q^2
 q_{a} = q - קבוע ושונה מ0 כי a סדרה הנדסית.
 לכן:
 q^2 גם הוא קבוע ושונה מ0. לכן:
 הוכחנו שb סדרה הנדסית כי מנתה קבועה ושונה מ0.

סכום האיברים הנמצאים במקומות הזוגיים בסדרה הנדסית:
\\[ s_{n} = \\frac{a_{1} * q^n - 1}{q - 1} \\]  
הסכום של n האיברים הראשונים בה:
\\[ s_{n new} = \\frac{a_{2} * ((q^2)^n - 1)}{q^2 - 1} = \\frac{a_{2} * ((q^2 * n) - 1)}{q^2 - 1} \\]  
''',
  'סדרת האיברים במקומות האי זוגיים בסדרה הנדסית': '''
סדרת האיברים במקומות האי זוגיים בכל - גם היא מהווה סדרה הנדסית.
 המנה שלה היא q^2 והאיבר הראשון בה a1
  הוכחה שהסדרה החדשה הנדסית:

 האיבר הכללי בה:
b_{n} = a_{n}
 האיבר הבא בה יקפוץ ב2 מהמיקום הנוכחי לכן:
 b_{n+1} = a_{n+2}

 בסדרה ההנדסית a_{n}:
 a_{n} = a_{1}q^n-1
 b_{n} =  a_{n} = a_{1}q^n-1
b_{n+1} =  a_{n+2} = a_{1}q^n+2-1
b_{n+1} =  a_{1}q^n+1 
מנת הסדרה החדשה:
 q = \\frac{ b_{n+1}}{ b_{n}} 
 q = \\frac{ a_{n+2}}{ a_{n}} 
 q = \\frac{a_{1}q^n+1}{a_{1}q^n-1}
 q = q^n+1-(n-1) = q^n-n+1+1 
 q_{b} = q^2
 q_{a} = q - קבוע ושונה מ0 כי a סדרה הנדסית.
 לכן:
 q^2 גם הוא קבוע ושונה מ0. לכן:
 הוכחנו שb סדרה הנדסית כי מנתה קבועה ושונה מ0.

סכום האיברים הנמצאים במקומות הזוגיים בסדרה הנדסית:
\\[ s_{n} = \\frac{a_{1} * q^n - 1}{q - 1} \\]  
הסכום של n האיברים הראשונים בה:
\\[ s_{n new} = \\frac{a_{1} * ((q^2)^n - 1)}{q^2 - 1} = \\frac{a_{1} * ((q^2 * n) - 1)}{q^2 - 1} \\]  
''',

  'סדרה הנוצרת על ידי העלאה בריבוע של כל איברי הסדרה הנוכחית':'''
\\[a_{1}^2,a_{2}^2,a_{3}^2,....,a_{n}^2\\] 
 הוכחה שהסדרה החדשה הנדסית:

 האיבר הכללי בה:
b_{n} = a_{n}^2
 האיבר הבא בה יקפוץ ב2 מהמיקום הנוכחי לכן:
 b_{n+1} = a_{n+1}^2
דרך א':
 בסדרה ההנדסית a_{n}:
 a_{n} = a_{1}q^n-1
 b_{n} =  a_{n}^2 = (a_{1}q^n-1)^2
b_{n} = a_{1}^2 (q^n-1)^2
b_{n} = a_{1}^2 q^2(n-1)

a_{n+1} = a_{1}q^n-1+1
a_{n+1} = a_{1}q^n 
b_{n+1} = a_{n+1}^2 = (a_{1}q^n)^2
b_{n+1} = a_{1}^2 q^2n

מנת הסדרה החדשה:
 q = \\frac{ b_{n+1}}{ b_{n}} 
 q = \\frac{ a_{n+1}^2}{ a_{n}^2} 
 q = \\frac{a_{1}^2 q^2(n+1)}{a_{1}^2 q^2n}
 q = q^2(n+1)-2n = q^(2n-2n+2) = q^2
 q_{b} = q^2
 דרך ב': הרבה יותר קצרה ופשוטה:
 q_{b} = \\frac{ b_{n+1}}{ b_{n}} 
 q_{b} = \\frac{ a_{n+1}^2}{ a_{n}^2} 
 q_{b} = \\frac{ a_{n+1}}{ a_{n}}^2
 \\frac{ a_{n+1}}{ a_{n}} = q - כי a סדרה הנדסית שמנתה q

 q_{b} = q^2

 q_{a} = q - קבוע ושונה מ0 כי a סדרה הנדסית.
 לכן:
 q^2 גם הוא קבוע ושונה מ0. לכן:
 הוכחנו שb סדרה הנדסית כי מנתה קבועה ושונה מ0.

סכום האיברים הנמצאים במקומות הזוגיים בסדרה הנדסית:
\\[ s_{n} = \\frac{a_{1} * q^n - 1}{q - 1} \\]  
הסכום של n האיברים הראשונים בה:
\\[ s_{n new} = \\frac{a_{1}^2 * (q^2)^n - 1}{q^2 - 1} = \\frac{a_{1}^2 * ((q^2 * n) - 1)}{q^2 - 1} \\]  
''',

  'סדרה הנוצרת משינוי סימן של כל האיברים הזוגיים/ האי זוגיים בסדרה הנוכחית': '''
\\[ a_{1},-a_{2},a_{3},-a_{4},\\ldots \\]

או  

\\[ -a_{1},a_{2},-a_{3},a_{4},\\ldots \\]

הוכחה שהסדרה החדשה הנדסית:  
זהה בשתי הסדרות:  
האיבר הכללי בסדרה הוא \\[a_{n}\\]  
לכן  \\[a_{n+1} = -a_{n+1}\\]  
נמצא את מנת הסדרה:  
\\[ q_{new} = \\frac{-a_{n+1}}{a_{n}} = -q = קבוע \\]  

סכום הסדרה החדשה:  
בסדרה הזאת \\[a_{1},-a_{2},a_{3},-a_{4},\\ldots \\]  
נציב בנוסחת סכום סדרה הנדסית:  
\\[ s_{n} = \\frac{a_{1}(q^n - 1)}{q - 1} \\]  
\\[ s_{n new} = \\frac{a_{1}((-q)^n - 1)}{-q - 1} \\]  
\\[ s_{n new} = -\\frac{a_{1}((-q)^n - 1)}{q + 1} \\]  

בסדרה הזאת \\[ -a_{1},a_{2},-a_{3},a_{4},\\ldots \\]  
נציב בנוסחת סכום סדרה הנדסית:  
\\[ s_{n} = \\frac{a_{1}(q^n - 1)}{q - 1} \\]  
\\[ s_{n new} = \\frac{-a_{1}((-q)^n - 1)}{-q - 1} \\]  
\\[ s_{n new} = -\\left(-\\frac{a_{1}((-q)^n - 1)}{q + 1}\\right) \\]  
\\[ s_{n new} = \\frac{a_{1}((-q)^n - 1)}{q + 1} \\]  

בסדרות כאלו הסכום יהיה פשוט ביותר:


''',

  'סדרה שבה מעלים בריבוע את איברי הסדרה המקורית, ומשנים סימן לאיברים במקומות הזוגיים': '''


\\[a_{1}^2,-a_{2}^2, a_{3}^2, -a_{4}^2.....]\\
הוכחה שהסדרה החדשה הנדסית:




\\[ s_{n new} = a_{1}^2 + (-a_{2}^2) + a_{3}^2 + (-a_{4}^2) + ..... \\]  
\\[ s_{n new} = a_{1}^2 + a_{3}^2 + ..... + (-a_{2}^2) + (-a_{4}^2) + ..... \\]  
\\[ s_{n new} = s_{סכום ריבועי האיברים במיקומים האי זוגיים} - s_{סכום ריבועי האיברים במיקומים הזוגיים}\\]   
''',

  'שינוי סימני האיברים במקומות הזוגיים': '''
\\[a_{1},-a_{2}, a_{3}, -a_{4}.....]\\
הוכחה שהיא הנדסית:



\\[ s_{n new} = a_{1} + (-a_{2}) + a_{3} + (-a_{4}) + ..... \\]  
\\[ s_{n new} = a_{1} + a_{3} + ..... + (-a_{2}) + (-a_{4}) + ..... \\]  
\\[ s_{n new} = s_{האיברים במיקומים האי זוגיים} - s_{האיברים במיקומים הזוגיים}\\]   
''',

  'העלאת איברי הסדרה בריבוע, ושינוי סימני האיברים במקומות הזוגיים': '''
\\[a_{1}^2,-a_{2}^2, a_{3}^2, -a_{4}^2.....]\\
הוכחה שהסדרה החדשה הנדסית:
//חסר''',
'סדרת האיברים ההופכיים לאיברי הסדרה הנוכחית':'''
\\[\\frac{1}{a_{1}}, \frac{1}{a_{2}}, \frac{1}{a_{3}},\frac{1}{a_{4}}....\\]

הוכחה שסדרה זו הנדסית:
 בסדרה ההנדסית a_{n}:
 a_{n} = a_{1}q^n-1
 b_{n} =  \\frac{{1}{a_{n}} 
b_{n} = \\frac{1}{a_{1} q^n-1}

a_{n+1} = a_{1}q^n-1+1
a_{n+1} = a_{1}q^n 
b_{n+1} =\\frac{1}{a_{n+1}}
b_{n+1} = \\frac{1}{a_{1} q^n}

מנת הסדרה החדשה:
 q_{b} = \\frac{ b_{n+1}}{ b_{n}} 
 q_{b} = \\frac{\\frac{1}{a_{1} q^n}}{\\frac{1}{a_{1} q^n-1}} 
 q_{b} = \\frac{a_{1} q^n-1}}{a_{1} q^n}
 q_{b} = \\frac{q^n-1}}{q^n} = q^n-1-n
 q_{b} = q^-1 = \\frac{1}{q}
  דרך ב: הרבה יותר פשוטה וקצרהף

סכומה:
\\[ s_{n new} = a_{1} + (-a_{2}) + a_{3} + (-a_{4}) + ..... \\]  
\\[ s_{n new} = a_{1} + a_{3} + ..... + (-a_{2}) + (-a_{4}) + ..... \\]  
\\[ s_{n new} = s_{האיברים במיקומים האי זוגיים} - s_{האיברים במיקומים הזוגיים}\\]   
''',

},

    },
  };

final Map<String, bool> sectionExpanded = {};
  final Map<String, Map<String, Map<String, bool>>> subButtonStates = {};

  @override
  void initState() {
    super.initState();

    sectionExpanded.clear();
    subButtonStates.clear();

    topicDetails.forEach((topic, mainSections) {
      mainSections.forEach((section, subItems) {
        sectionExpanded[section] = false;
      });

      subButtonStates[topic] = {};
      mainSections.forEach((section, subItems) {
        subButtonStates[topic]![section] = {};
        subItems.forEach((subTitle, subText) {
          subButtonStates[topic]![section]![subTitle] = false;
        });
      });
    });
  }

  void toggleSection(String section) {
    setState(() {
      sectionExpanded[section] = !(sectionExpanded[section] ?? false);
    });
  }

  void toggleSubItem(String topic, String section, String subItem) {
    setState(() {
      final current = subButtonStates[topic]![section]![subItem]!;
      subButtonStates[topic]![section]![subItem] = !current;
    });
  }

Widget mathTextWidget(String text) {
  // מפצלים את הטקסט לפיסקאות, ומחפשים נוסחאות בין \[ ... \]
  final regex = RegExp(r'(\\\[.*?\\\])', multiLine: true, dotAll: true);
  final spans = <InlineSpan>[];

  int lastEnd = 0;
  for (final match in regex.allMatches(text)) {
    if (match.start > lastEnd) {
      spans.add(TextSpan(text: text.substring(lastEnd, match.start)));
    }
    final mathExpression = match.group(0)!;
    final cleaned = mathExpression.substring(2, mathExpression.length - 2); // מסירים את \[ ו-\]
    spans.add(WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: Math.tex(
        cleaned,
        mathStyle: MathStyle.text,
        textStyle: const TextStyle(fontSize: 16),
      ),
    ));
    lastEnd = match.end;
  }
  if (lastEnd < text.length) {
    spans.add(TextSpan(text: text.substring(lastEnd)));
  }

  return RichText(
    textAlign: TextAlign.right,
    textDirection: TextDirection.rtl,
    text: TextSpan(
      style: const TextStyle(fontSize: 16, color: Colors.black),
      children: spans,
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    final topicData = topicDetails[selectedTopic];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('פרק שני')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'בס”ד',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 16),
              const Text(
                '''שאלון 571: פרק שני – אינדוקציה, סדרות והסתברות

בפרק זה 2 שאלות:
שאלה אחת בסדרות (שאלה 2)  
ושאלה אחת בהסתברות (שאלה 3).  
עליכם לבחור ולענות על שאלה אחת בלבד מתוך השתיים.
בפרק זה סגנון השאלות הוא אלגברי - דרך הפתרון האלגברית והצגת כלל הנוסחאות וההצבות בהן אתם משתמשים היא חשובה ורלוונטית לניקוד שתקבלו עבור תשובתכם. פרטו את כל שלבי הפתרון.
''',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 24),
              DropdownButton<String>(
                isExpanded: true,
                value: selectedTopic == 'בחר נושא' ? null : selectedTopic,
                hint: const Text('בחר נושא'),
                items: topicDetails.keys.map((String topic) {
                  return DropdownMenuItem<String>(
                    value: topic,
                    child: Text(
                      topic,
                      textAlign: TextAlign.right,
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedTopic = newValue;
                      knowsTopic = false;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              if (selectedTopic != 'בחר נושא' && topicData != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
             ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: knowsTopic ? Colors.green.shade600 : Colors.red.shade600,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    elevation: 5,
  ),
  onPressed: () {
    setState(() {
      knowsTopic = !knowsTopic;
    });
  },
  child: Text(
    knowsTopic ? '✅ יודע' : '❌ לא יודע',
    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  ),
),

                    const SizedBox(height: 24),
                    ...topicData.entries.map((entry) {
                      final sectionTitle = entry.key;
                      final subItems = entry.value;

                      final isSectionExpanded = sectionExpanded[sectionTitle] ?? false;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Card(
  elevation: 4,
  margin: const EdgeInsets.symmetric(vertical: 6),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
  child: ElevatedButton(
    onPressed: () => toggleSection(sectionTitle),
    style: ElevatedButton.styleFrom(
      backgroundColor: isSectionExpanded ? Colors.deepPurple.shade400 : Colors.grey.shade400,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      elevation: 0,
    ),
    child: Align(
      alignment: Alignment.centerRight,
      child: Text(
        sectionTitle,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white),
      ),
    ),
  ),
),

                          if (isSectionExpanded)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: subItems.entries.map((subEntry) {
                                  final subTitle = subEntry.key;
                                  final subText = subEntry.value;
                                  final isVisible = subButtonStates[selectedTopic]![sectionTitle]![subTitle]!;

                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      ElevatedButton(
  onPressed: () => toggleSubItem(selectedTopic, sectionTitle, subTitle),
  style: ElevatedButton.styleFrom(
    backgroundColor: isVisible ? Colors.deepPurple.shade700 : Colors.grey.shade300,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
  ),
  child: Align(
    alignment: Alignment.centerRight,
    child: Text(
      subTitle,
      textAlign: TextAlign.right,  // יישור לימין עבור עברית
      softWrap: true,              // מאפשר שבר שורות
      overflow: TextOverflow.visible, // לא ייחתך
      style: const TextStyle(
        fontSize: 14,              // ניתן לשנות לפי אורך הטקסט
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
  ),
),

  if (isVisible)
                                        Container(
  padding: const EdgeInsets.all(14),
  margin: const EdgeInsets.only(bottom: 12),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 6,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: mathTextWidget(subText),
),

                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          const SizedBox(height: 24),
                        ],
                      );
                    }).toList(),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}


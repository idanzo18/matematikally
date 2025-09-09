import 'package:flutter/material.dart';
import 'package:matematikally/screens/GraphVsDerivativeStoryScreen.dart';
import 'package:matematikally/screens/InequalitiesStoryScreen.dart';
import 'package:matematikally/screens/IntegralsStoryScreen.dart';
import 'package:matematikally/screens/NigzeretStoryScreen.dart';
import 'package:matematikally/screens/TransformationsStoryScreen.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class Chapter4571 extends StatefulWidget {
  const Chapter4571({super.key});

  @override
  State<Chapter4571> createState() => _Chapter4571State();
}

class _Chapter4571State extends State<Chapter4571> {
  // --- הנתונים שלך ---
  // שומר מצב פתיחה של כל כפתור משנה לפי מזהה ייחודי
final Map<String, bool> subButtonOpenStates = {};
Map<String, bool> subButtonExpanded = {};


// כפתורים ייחודיים לכל כפתור משנה
final Map<String, List<String>> subButtonActions = {
  'הגדרה כללית': ['המשך לקרוא', 'צפה בדוגמה', 'פתח שאלה', 'בדוק הבנה', 'סיכום'],
  'דוגמאות': ['דוגמה 1', 'דוגמה 2', 'דוגמה 3', 'שאלות על הדוגמה', 'למידע נוסף'],
  'תרגילים': ['תרגיל 1', 'תרגיל 2', 'תרגיל 3', 'פתרונות', 'הסברים'],
  'הערות': ['הערה חשובה 1', 'הערה חשובה 2', 'זכור תמיד', 'שגיאות נפוצות', 'טיפים'],
  'פתרונות': ['פתרון מלא', 'הסבר שלב-שלב', 'הצג גרף', 'שיתוף פתרון', 'תרגיל נוסף'],
  // וכן הלאה...
};

  final List<String> elementaryTitles = [
    'תחום הגדרה',
    'אסימפטוטות מאונכות לצירים',
    'מצא את שיעורי נקודות החיתוך של הפונקציה עם הצירים',
    'קבע אם הפונקציה היא זוגית/אי זוגית/לא זוגית ולא אי זוגית',
    'נקודות קיצון',
    'תחומי עלייה וירידה',
    'נקודות פיתול',
    'תחומי קעירות כלפי מעלה/מטה',
    'תחומי חיוביות/שליליות',
    'שרטוט סקיצה של גרף הפונקציה',
  ];

  final List<String> elementaryTexts = [
    'תחום הגדרה של פונקציה הוא התחום בו הפונקציה נמצאת. לא כל פונקציה נמצאת בכל ערכי X הקיימים במערכת הצירים. יש פונקציה שמוגדרת רק לערכי X מסויימים או שמוגדרת לכל ערכי X מלבד כמה מסויימים.',
    'אסימפטוטות הן ישרים המאונכים לצירים. בקרבת ישרים אלו הפונקציה “תשאף” - תתקרב לערך מסוים.',
    '''נקודות חיתוך עם הצירים הן הנקודות בהן הפונקציה חותכת את ציר X ואת ציר Y.
    איך נמצא?
    נקודות חיתוך עם ציר X: נציב בפונקציה f(X) = 0(y=0) נפתור את המשוואה ונמצא את הXים שיצאו לנו.
    לבסוף נכתוב בתשובה סופית:
    בהנחה שיצא לנו שפתרונות המשוואה הם: X1, X2
    נקודות חיתוך עם ציר X הן: (X1,0), (X2,0) ...
    
    נקודות חיתוך עם ציר Y: נציב בפונקציה x=0  ונחשב את ערך הביטוי שיוצא לנו, נגיד שיוצא לנו: f(0) =n(nמספר )
    בהנחה שיצא לנו: y = n(n מספר)
    נקודת חיתוך עם ציר : (0,n)
  
    ''',
    '''פונקציה זוגית- 
    פונקציה שמקיימת f(x) = f(-x)
    היא סימטרית ביחס לציר Y כמו בתמונה הבאה:
    
    פונקציה אי זוגית היא פונקציה שמקיימת-
    
    פונקציה שמקיימת -f(x) = f(-x)
    היא סימטרית ביחס לראשית הצירים כמו בתמונה הבאה:
    

    פונקציה לא זוגית ולא אי זוגית-
    פונקציה שמקיימת 
    f(x) = f(-x)
וגם
-f(x) = f(-x)
פונקציה שהיא לא סימטרית לא ביחס לציר Y ולא ביחס לראשית הצירים, כמו לדוגמה בתמונה הבאה:



    ''',
    '''2 דרכים בחרו מה שנוח לכם
דרך 1
גוזרים את הפונקציה. נמצא את f'(X).
לאחר שסיימנו לגזור נפתור את המשוואה f'(X)=0.
בפתרון המשוואה יכולים להיות 3 מקרים:
יצא שאין פתרון למשוואה= אין נקודות קיצון לפונקציה.
יצא פתרון אחד או יותר למשוואה= נקרא לפתרונות אלו נקודות חשודות כקיצון.
דרך 1 
טבלת ערכים
נבנה טבלה שמכסה את כל הערכים שיכוליפ להיות לאיקס.
מה נציב בטבלה?
נקודות אי הגדרה-
הפתרונות של המשוואה ממקודם.
נבדוק את.הסביבה סביב הנקודות הללו ונברר אם במעבר דרך נקודה חשודה יש שינוי בסימן הנגזרת.
אם כן- נקודת קיצון
אם לא- לא קיצון.
דרך 2 
גוזרים את הפונקציה פעם שנייה. נמצא את f''(X). 
נציב כל אחת מהנקודות שיצאן מקודם כחשודות, בנגזרת השנייה.
אם התוצאה חיובית- נקודת מינימום קיצון
אם התוצאה שלילית- נקודת מקסימום קיצון.
אם התוצאה 0- לא קיצון(פיתול- נושא אחר שתוכלו למצוא בעמוד זה)
לבסוף לא לשכוח שמבקשים נקודות קיצון.
כשמבקשחם נקודה- התשובה חייבת להיות מורכבת מx ומy לכן ניקח את x שיצא כקיצון ונמצא את y שלו.
אם יש לי את x ואני רוצה למצוא את y שלו, אני מציב אותן בפונקציה המקוריתתתת.
ככה מוצאים נקודות קיצון.''',
    'איך למצוא תחומי עלייה וירידה...',
    '''למציאת נקודות פיתול של פונקציה f(x) נהיה חייבים לגזור את הפונקציה פעמיים ולמצוא את f''(X).
    לאחר מכן נפתור את המשוואה f''(x)=0
    נמצא את הפתרונות שלה.
    כל פתרונות אלו נקראים נקודות פיתול של f(X).
    לא לשכוח אחרי שמצאנו את ערכי X אלו נחזור להציב כל אחד מהם בפונקציה המקורית f(x) ונמצא את ערך Y של כל X ולבסוף נרשום תשובה סופית:
    נקודות הפיתול הן:
    (X1,Y1ׁׁ)....  ''',
    '''תחומי קעירות כלפי מעלה ומטה הם תחומים בהם הפונקציה מתנהגת בצורה קערתית" כמו בשרטוטים הבאים:
    קעירות כלפי מעלה
    קעירות כלפי מטה
     על מנת למצוא תחומים אלו נהיה חייבים גזור את הפונקציה פעמיים ולמצוא את הנגזרת השנייה של הפונקציה- f''(X)
     לאחר מכן:
    נבנה טבלת ערכים לכל ערכי X.
//לפרט
    אם f''(x)>0 - זה תחום קעירות כלפי מעלה
    אם f''(x)<0 - זה תחום קעירות כלפי מטה
    ''',
    '''תחום חיוביות/ אי שליליות של פונקציה -  התחום שבו גרף הפונקציה נמצא מעל ציר X כמו בתמונה הבאה:
    
על מנת למצוא תחום זה אפשר:

 ולבדוק לפיו מתי הפונקציה מעל ציר X.אם נתון שרטוט- להתבונן בשרטוט
אם לא נתון גרף ונתון ביטוי אלגברי לפונקציה- נפתור את אי השוויון f(x) >0. ותחום החיוביוות יהיה התחום שיוצא בפתרון של אי השוויון. וזו תהיה התשובה הסופת.
    תחום שליליות/ אי חיוביות של פונקציה -  התחום שבו גרף הפונקציה נמצא מעל ציר X כמו בתמונה הבאה:
    
    
על מנת למצוא תחום זה אפשר:
 ולבדוק לפיו מתי הפונקציה מתחת לציר X.אם נתון שרטוט- להתבונן בשרטוט
אם לא נתון גרף ונתון ביטוי אלגברי לפונקציה- נפתור את אי השוויון f(x) < 0. ותחום השליליות יהיה התחום שיוצא בפתרון של אי השוויון. וזו תהיה התשובה הסופת.

    ''',
    'הנחיות לשרטוט סקיצה מדויקת של הגרף...',
  ];

  final Map<int, List<String>> elementarySubButtonNames = {
    0: ['הגדרה כללית', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    1: ['הגדרה', 'דוגמאות אסימפטוטות', 'תרגילים', 'הערות', 'פתרונות'],
    2: ['הוראות', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    3: ['הסבר זוגיות', 'הסבר אי זוגיות', 'דוגמאות', 'הערות', 'תרגילים'],
    4: ['הגדרה', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    5: ['הסבר', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    6: ['הגדרה', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    7: ['הסבר', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    8: ['הסבר', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
    9: ['הנחיות', 'דוגמאות', 'תרגילים', 'הערות', 'פתרונות'],
  };

  final List<String> thinkingTitles = [
   ' נתון שהפונקציה עוברת בנקודה (x,y)',
    'יש לפונקציה נקודת קיצון בנקודה בה x=...',
   ' יש לפונקציה נקודת קיצון בנקודה בה Y=...',
    
    'ערך מוחלט של פונקציה ונקודות קיצון חדשות',
  'יש לפונקציה אסימפטוטה ב X=',
  'יש לפונקציה אסימפטוטה ב Y=',
  'אין לפונקציה אסימפטוטות מאונכות לצירים כלל ב X=',
    'שיפוע המשיק לגרף בנקודה בה x= הוא..',
    'שיפוע המשיק לגרף בנקודה בה Y= הוא..',
'כמה פתרןנות יש למשוואה f(X) = ',
'מצא באילו תחומים הגרף של פונקציה F(X) נמצא מעל גרף הפונקציה g(x)',
'h(x) = g(x)f(X). מצא את ....',
'האם יצכן שהישרy=mx + b משיק לגרף?',
'האם יש לפונקציה משיק ששיפועו שווה ל....'];
  

  final List<String> thinkingTexts = [
    'תוכן חשיבה לניתוח פונקציות...',
    'תוכן חשיבה לפתרון בעיות...',
    'תוכן חשיבה לדינמיקה של פונקציות...',
    'תוכן חשיבה לשימושים מעשיים...',
    'תוכן חשיבה לפונקציות מורכבות...'
    'תוכן חשיבה לניתוח גרפים...',
    'תוכן חשיבה לגזירות מתקדמות...',
    'תוכן חשיבה לאינטגרלים בשיטות שונות...',
    'תוכן חשיבה לתרגילים מורכבים...',
    'תוכן חשיבה לסיכום והבנה עמוקה...',
  ];

  final Map<int, List<String>> thinkingSubButtonNames = {
    0: ['ניתוח 1', 'תרגיל 1', 'פתרון 1', 'טיפ 1', 'סיכום 1'],
    1: ['ניתוח 2', 'תרגיל 2', 'פתרון 2', 'טיפ 2', 'סיכום 2'],
    2: ['ניתוח 3', 'תרגיל 3', 'פתרון 3', 'טיפ 3', 'סיכום 3'],
    3: ['ניתוח 4', 'תרגיל 4', 'פתרון 4', 'טיפ 4', 'סיכום 4'],
    4: ['ניתוח 5', 'תרגיל 5', 'פתרון 5', 'טיפ 5', 'סיכום 5'],
    5: ['ניתוח 6', 'תרגיל 6', 'פתרון 6', 'טיפ 6', 'סיכום 6'],
    6: ['ניתוח 7', 'תרגיל 7', 'פתרון 7', 'טיפ 7', 'סיכום 7'],
    7: ['ניתוח 8', 'תרגיל 8', 'פתרון 8', 'טיפ 8', 'סיכום 8'],
    8: ['ניתוח 9', 'תרגיל 9', 'פתרון 9', 'טיפ 9', 'סיכום 9'],
    9: ['ניתוח 10', 'תרגיל 10', 'פתרון 10', 'טיפ 10', 'סיכום 10'],
  };
  final List<MainContent> contents = [
  MainContent(
    title: 'הגדרה',
    mainText: 'כאן הטקסט הראשי עבור תחום הגדרה...',
    types: [
      SubContent(title: 'סוג 1', text: 'תוכן פנימי לסוג 1 בהגדרה'),
      SubContent(title: 'סוג 2', text: 'תוכן פנימי לסוג 2 בהגדרה'),
      SubContent(title: 'סוג 3', text: 'תוכן פנימי לסוג 3 בהגדרה'),
      SubContent(title: 'סוג 4', text: 'תוכן פנימי לסוג 4 בהגדרה'),
    ],
  ),
  MainContent(
    title: 'אסימפטוטות',
    mainText: 'כאן הטקסט הראשי עבור אסימפטוטות...',
    types: [
      SubContent(title: 'סוג A', text: 'תוכן פנימי לסוג A באסימפטוטות'),
      SubContent(title: 'סוג B', text: 'תוכן פנימי לסוג B באסימפטוטות'),
      SubContent(title: 'סוג C', text: 'תוכן פנימי לסוג C באסימפטוטות'),
      SubContent(title: 'סוג D', text: 'תוכן פנימי לסוג D באסימפטוטות'),
    ],
  ),
  // הוסף עוד תחומים במידת הצורך...
];
// מילון עם הטקסטים הייחודיים לכל סעיף ראשי (לפי אינדקס או שם הסעיף)
final Map<int, String> mainSectionDialogTexts = {
  0: '''פונקציות פולינום:
   לדוגמה  f(x) = \\x^5 -2x^2 - 9
  תחום הגדרה תמיד - כל X.


פונקצית מנה
לדוגמה 

כל פונקציה שיש לה מכנה- תחום הגדרתה הוא פתרון אי השוויון:
 מכנה ≠ 0

פונקציית שורש:
לדוגמה 
0 ≤ תחום הגדרת פונקציית שורש הוא תמיד:
 הביטוי מתחת לשורש 
  
שילובים נפוצים:

פונקציית מנה ושורש:
מנה ושורש על כל המונה

 0 ≤ מונה 
וגם
מכנה ≠0 

מנה ושורש על כל המכנה:
 0 ≤ מכנה 
וגם
מכנה ≠0 

כלומר:
מכנה > 0 

מנה ושורש איפה שהוא במונה/במכנה/ גם וגם ולאו דווקא על כל המונה/מכנה
 0 ≤ כל ביטוי מתחת לשורש 
 וגם 
 מכנה ≠0 
g(x) =  \\sqrt{f(x)}:
 תחום ההגדרה של g(x)

0 ≤ g(X) 

g(x) =  \\frac{{1}{f(x)}:
 תחום ההגדרה של g(x)
f(x) ≠0 
g(x) =  \\[\\frac{{1}{\\sqrt{f(x)}}]\\:
f(x) > 0

  ''',
  1: '''

אסימפטוטה אנכית - אסמיפטוטה המאונכת לציר X:
אסימפטוטה אנכית - נקודת אי הגדרה שלא מאפסת את מונה הפונקציה.
שלבים:
מכנה = 0. - נפתור את המשוואה הזאת.
נציב כל אחד מערכי X שיצאו במונה.
אם ערך מאפס את המונה - נצמצם את המונה והמכנה של הפונקציה ככל הניתן עד שנגיע לצמצום מקסימלי. נבדוק אם כעת עדיין הנקודות שמצאנו מאפסות את המכנה.
אלו שכן מאפסות- אסימפטוטות אנכיות של הפונקציה.
אלו שלא מאפסות- "חורים" בפונקציה.
לסיכום-
נכתוב אילו נקודות הן אסימפטוטות אנכיות (אם יש כאלו)
נכתוב אילו נקודות הן חורים(נציב את הX של מה שיצא כ"חור" בפונקציה המקורית(לא המצומצמת) ונמצא את Y של החור ולבסוף נרשום "חור" ואת הנקודה.)
שרטוט איך תיראה אסימפטוטה אנכית ואית תיראה הפונקציה בקרבתה:

//תמונות של התנהגות בקרבת אסימפםטוטה אנכית

גרף הפונקציה בחיים לא יוכל לחתוך את האסימפטוטות האנכיות שלו, הוא רק יתקרב אליהן. אם ייראה ששרטטתם שהפונקציה חותכת את האסימםפטוטה האנכית כמו בציור הבא, יורידו לכם ניקוד על הגרף.
אסימפטוטה אופקית:
איך נכתוב? y=מספר, לדוגמה y=8.

איך נמצא?
תמיד נסתכל על החזקה הכי גבוה במונה ובמכנה ונסמן אותה:
//תמונה
נזהה את x בחזקה הכי גבוהה במונה ונסמן לנו אותו עם מרקר/נקיף אותו.
נזהה את x בחזקה הכי גבוהה במכנה ונסמן לנו אותו עם מרקר/נקיף אותו.
כעת נבדוק
אם מה שיצא במונה גדול ממה שיצא במכנה קטן או שווה לו?
החוקים הם:
אם מעלת המונה גדולה ממעלת המכנה- אין לפונקציה אסימפטוטה אופקית כלל
אם מעלת המונה קטנה ממעלת המכנה- יש לפונקציה אסימפטוטה אופקית והיא y=0.
אם מעלת המונה שווה למעלת המכנה- יש לפונקציה אסימפטוטה אופקית והיא 
y= מעלת מונה חלקי מעלת מכנה

איך נראית אסימפטוטה אופקית?


אסימפטוטה אופקית יכולה להיחתך על ידי הפונקציה בצד אחד בלבד.

מקרים מיוחדים ונפוצים:

אם יש שורש על המונה/המכנה, החזקה של המונה/מכנה היא לא החזקה שכתובה אלא החזקה שכתובה חלקי 2. לדוגמה://דוגמה


ובמקרה כזה יש 2 אסימםפטוטות אופקיות מכיוון שכשעושים שורש למקדם של X יוצאות 2 תשובות לכן האסימפטוטת האופקיות בפונקציית מנה עם שורש:


סעיפים שחוזרים על עצמם:

g(x) =  \\sqrt{f(x)}:
האסימפטוטות של g(x):


g(x) =  \\frac{{1}{f(x)}:

g(x) =  \\frac{{1}{\\sqrt{f(x)}}:



''',
  2: 'טקסט ייחודי לסעיף דוגמאות',
  // הוסף עוד לפי הצורך
};

final List<Widget Function()> storyScreensBuilders = [
  () => const NigzeretStoryScreen(),
  () => const IntegralsStoryScreen(),
  () => const GraphVsDerivativeStoryScreen(),
  () => InequalitiesStoryScreen(),
  () => const TransformationsStoryScreen(),
];




  // שמירת מצב ההרחבה לסעיפים
  bool elementarySectionExpanded = false;
  bool thinkingSectionExpanded = false;

  // מצב הרחבה של סעיפי המשנה
  List<bool> elementaryExpanded = [];
  List<bool> thinkingExpanded = [];

  // סטורי עיגולים - שמות וכותרות
  final List<String> storyTitles = [
    'נגזרות',
    'אינטגרלים',
    'קשר בין גרף פונקציה ונגזרת',
    'אי שוויונות',
    'טרנספורמציות',
    'גרף ללא תבנית אלגברית'
  ];

  // תוכן שיופיע בסטורי כשילחצו על עיגול
  final List<String> storyContents = [
    'תוכן מורחב על נגזרות...',
    'תוכן מורחב על אינטגרלים...',
    'הסברים על הקשר בין גרף פונקציה לנגזרת...',
    'אי שוויונות ופתרונם עם דוגמאות...',
    'פתרון נוסף מורחב...',
  ];

  @override
  void initState() {
    super.initState();
    elementaryExpanded = List.filled(elementaryTitles.length, false);
    thinkingExpanded = List.filled(thinkingTitles.length, false);
  }

  void _openContentDialog(List<String> options, String title) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.5,
            maxWidth: 350,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: options.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final opt = options[index];
                    return ListTile(
                      title: Text(opt, style: const TextStyle(fontSize: 18)),
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: 18, color: Colors.blueAccent),
                      onTap: () {
                        Navigator.pop(context);
                        _openDummyScreen(opt);
                      },
                    );
                  },
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('סגור',
                      style: TextStyle(color: Colors.blueAccent)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _openDummyScreen(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(
            child:
                Text('תוכן עבור "$title"', style: const TextStyle(fontSize: 24)),
          ),
        ),
      ),
    );
  }

  void _openStoryDialog(int index) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.6,
            maxWidth: 350,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(storyTitles[index],
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple)),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(storyContents[index],
                      style:
                          const TextStyle(fontSize: 18, color: Colors.black87)),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('סגור',
                      style: TextStyle(color: Colors.deepPurple)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
Widget _buildSubButtons(int index, bool isElementary) {
  if (isElementary) {
    final mainTitle = elementaryTitles [index]; // נניח שיש לך רשימה כזו עם שמות הסעיפים
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade700,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Container(
                padding: const EdgeInsets.all(16),
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                  maxWidth: 350,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'סוגים של $mainTitle',
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          mainSectionDialogTexts[index] ?? 'אין תוכן זמין לסעיף זה.',
                          style: const TextStyle(fontSize: 18, color: Colors.black87),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('סגור', style: TextStyle(color: Colors.blueAccent)),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
        child: const Text(
          'סוגים',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  } else {
    // הקוד הקיים שלך לחשיבה או לשאר הסוגים
    // ...
    return Container();
  }
}



  Widget _buildExpansionList(List<String> titles, List<String> texts,
      List<bool> expandedList, bool isElementary) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: titles.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 3,
          child: ExpansionTile(
            tilePadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            collapsedBackgroundColor: Colors.grey.shade100,
            backgroundColor: Colors.blue.shade50,
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            title: Text(
              titles[index],
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.blue.shade900,
              ),
            ),
            subtitle: expandedList[index]
                ? Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      texts[index],
                      textAlign: TextAlign.right,
                      style:
                          const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  )
                : null,
            initiallyExpanded: expandedList[index],
            onExpansionChanged: (bool expanded) {
              setState(() {
                expandedList[index] = expanded;
              });
            },
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 20, bottom: 12),
                child: _buildSubButtons(index, isElementary),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('פרק רביעי'),
        backgroundColor: Colors.blue.shade700,
      ),
body: SingleChildScrollView(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
            const Text(
              'בחרו נושא מהכפתורים להלן, כל כפתור ניתן להרחבה ולחיצה על כפתורי המשנה שלו מובילה למסכים מתאימים:',
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            // --- טקסט קבוע עם ההסבר לסטורי ---

            const Text(
              'לרכישת מיומנויות למדיה לפתרון שאלות בחקירת פונקציה',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.right,
            ),

            const SizedBox(height: 10),

            // --- עיגולי סטורי אופקיים ---
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: storyTitles.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => storyScreensBuilders[index](),
            ),
          );



},
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.blue.shade300,
                            child: Text(
                              storyTitles[index][0],
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 6),
                          SizedBox(
                            width: 70,
                            child: Text(
                              storyTitles[index],
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // --- כותרת וסעיפי חקירה אלמנטרית עם accordion ---

            GestureDetector(
              onTap: () {
                setState(() {
                  elementarySectionExpanded = !elementarySectionExpanded;
                });
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade700,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'סעיפי חקירה אלמנטרית',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Icon(
                      elementarySectionExpanded
                          ? Icons.expand_less
                          : Icons.expand_more,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

if (elementarySectionExpanded)
  _buildExpansionList(
      elementaryTitles, elementaryTexts, elementaryExpanded, true),

              

            const SizedBox(height: 12),

            // --- כותרת וסעיפי חשיבה עם accordion ---

            GestureDetector(
              onTap: () {
                setState(() {
                  thinkingSectionExpanded = !thinkingSectionExpanded;
                });
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade700,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'סעיפי חשיבה',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Icon(
                      thinkingSectionExpanded
                          ? Icons.expand_less
                          : Icons.expand_more,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

const SizedBox(height: 8),

if (thinkingSectionExpanded)
  _buildExpansionList(
    thinkingTitles,
    thinkingTexts,
    thinkingExpanded,
    false,
  ),

          ],
        ),
      ),
    );
  }
}
class SubContent {
  final String title;
  final String text;
  SubContent({required this.title, required this.text});
}

class MainContent {
  final String title;    // שם התחום
  final String mainText; // הטקסט שמוצג מתחת לכותרת
  final List<SubContent> types; // רשימת סוגים בדיאלוג
  MainContent({required this.title, required this.mainText, required this.types});
}

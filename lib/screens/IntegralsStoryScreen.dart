import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

enum KnowByHeartState { know, dontKnow }
enum PracticedState { practiced, notPracticed }

class ItemData {
  final String title;
  final String content;
  KnowByHeartState knowByHeart;
  PracticedState practiced;

  ItemData({
    required this.title,
    required this.content,
    this.knowByHeart = KnowByHeartState.dontKnow,
    this.practiced = PracticedState.notPracticed,
  });
}

class IntegralsStoryScreen extends StatefulWidget {
  const IntegralsStoryScreen({super.key});

  @override
  State<IntegralsStoryScreen> createState() => _IntegralsStoryScreenState();
}

class _IntegralsStoryScreenState extends State<IntegralsStoryScreen> {
  final List<ItemData> _items = [
    ItemData(
      title: "נוסחה: \\int a \\, dx = ax + C",
      content: '''
אינטגרל של מספר קבוע a ביחס ל-x הוא פשוט: 
תוצאה היא a כפול x ועוד קבוע האינטגרציה C.
לדוגמה:
\\int 5 \\, dx = 5x + C
''',
    ),
    ItemData(
      title: "נוסחה: \\int x^n \\, dx = \\frac{x^{n+1}}{n+1} + C \\quad (n \\neq -1)",
      content: '''
נוסחה בסיסית לאינטגרל של חזקות של x.
לדוגמה:
\\int x^2 \\, dx = \\frac{x^{3}}{3} + C
''',
    ),
    ItemData(
      title: "נוסחה: \\int (f(x) + g(x)) \\, dx = \\int f(x) \\, dx + \\int g(x) \\, dx",
      content: '''
אינטגרל של סכום פונקציות = סכום האינטגרלים של כל אחת מהפונקציות.
''',
    ),
    ItemData(
      title: "נוסחה: \\int (f(x) - g(x)) \\, dx = \\int f(x) \\, dx - \\int g(x) \\, dx",
      content: '''
אינטגרל של הפרש פונקציות = הפרש האינטגרלים.
''',
    ),
    ItemData(
      title: "נוסחה: \\int (ax+b)^n \\, dx = \\frac{(ax+b)^{n+1}}{a(n+1)} + C",
      content: '''
אינטגרל של ביטוי לינארי בחזקה. שימוש בשיטת ההצבה (u-substitution) מוביל לתוצאה הזו.
''',
    ),
    ItemData(
      title: "נוסחה: \\int a f(x) \\, dx = a \\int f(x) \\, dx",
      content: '''
אם יש קבוע a לפני הפונקציה, פשוט נוציא אותו מחוץ לאינטגרל.
''',
    ),
    ItemData(
      title: "נוסחה: \\int f'(x) f(x)^n \\, dx = \\frac{f(x)^{n+1}}{n+1} + C",
      content: '''
שיטת ההצבה. נוסחה שימושית כשיש פונקציה כפול הנגזרת שלה.
''',
    ),
    ItemData(
      title: "נוסחה: \\int \\sin x \\, dx = -\\cos x + C",
      content: '''
האינטגרל של סינוס הוא מינוס קוסינוס ועוד קבוע.
''',
    ),
    ItemData(
      title: "נוסחה: \\int \\cos x \\, dx = \\sin x + C",
      content: '''
האינטגרל של קוסינוס הוא סינוס ועוד קבוע.
''',
    ),
  ];

  void _toggleKnowByHeart(int index) {
    setState(() {
      _items[index].knowByHeart =
          _items[index].knowByHeart == KnowByHeartState.know
              ? KnowByHeartState.dontKnow
              : KnowByHeartState.know;
    });
  }

  void _togglePracticed(int index) {
    setState(() {
      _items[index].practiced =
          _items[index].practiced == PracticedState.practiced
              ? PracticedState.notPracticed
              : PracticedState.practiced;
    });
  }

  Color _colorForKnowByHeart(KnowByHeartState state) =>
      state == KnowByHeartState.know ? Colors.green : Colors.red;

  Color _colorForPracticed(PracticedState state) =>
      state == PracticedState.practiced ? Colors.green : Colors.red;

  Widget _buildTextOrMath(String text, {double fontSize = 18}) {
    if (text.startsWith('נוסחה:')) {
      final formula = text.replaceFirst('נוסחה:', '').trim();
      return Math.tex(
        formula,
        textStyle: TextStyle(fontSize: fontSize),
        mathStyle: MathStyle.text,

      );
    } else {
      return Text(
        text,
        style: TextStyle(fontSize: fontSize),
        textAlign: TextAlign.right,
        textDirection: TextDirection.rtl,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('אינטגרלים'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'כאן יופיע הטקסט הקבוע שבחרת עבור מסך האינטגרלים.',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ExpansionTile(
                        key: Key('expansion_$index'),
                        title: _buildTextOrMath(item.title, fontSize: 18),
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            color: Colors.grey[100],
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                _buildTextOrMath(item.content, fontSize: 16),
                                const SizedBox(height: 12),
                                Text(
                                  item.knowByHeart == KnowByHeartState.know
                                      ? 'יודע בעל פה'
                                      : 'לא יודע בעל פה',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color:
                                        _colorForKnowByHeart(item.knowByHeart),
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ElevatedButton.icon(
                                      onPressed: () =>
                                          _toggleKnowByHeart(index),
                                      icon: const Icon(Icons.psychology),
                                      label: Text(
                                        item.knowByHeart ==
                                                KnowByHeartState.know
                                            ? 'יודע'
                                            : 'לא יודע',
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            _colorForKnowByHeart(item
                                                .knowByHeart),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    ElevatedButton.icon(
                                      onPressed: () =>
                                          _togglePracticed(index),
                                      icon: const Icon(Icons.edit),
                                      label: Text(
                                        item.practiced ==
                                                PracticedState.practiced
                                            ? 'תרגלתי'
                                            : 'לא תרגלתי',
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            _colorForPracticed(
                                                item.practiced),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

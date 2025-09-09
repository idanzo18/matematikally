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

class NigzeretStoryScreen extends StatefulWidget {
  const NigzeretStoryScreen({super.key});

  @override
  State<NigzeretStoryScreen> createState() => _NigzeretStoryScreenState();
}

class _NigzeretStoryScreenState extends State<NigzeretStoryScreen> {
  final List<ItemData> _items = [
    ItemData(title: "נוסחה: (n)'=0", content: '''n הוא כל מספר שאתם יכולים לדמיין.
לדוגמה:
(3)' = 0
(-1232425)' = 0
וכן הלאה.
זכרו! הנגזרת של כל מספר תמיד תהיה 0'''),

    ItemData(title: "נוסחה: (x^n)' = n x^{n-1}", content: '''זוהי הנגזרת של כל הביטויים שמכילים X בתוכם.
לדוגמה:
(X)' = 1 - כי החזקה של \\(x^{1-1} = x^{0} = 1*1 = 1\\) היא 1 לכן נעשה:
\\(3x^{8} \\Rightarrow 8*3x^{7} = 24x^{7}\\)
\\(-2x^{2} \\Rightarrow -2*2x^{1} = -4x\\)'''),

    ItemData(title: "נוסחה: (f(x) + g(x))' = f'(x) + g'(x)", content: '''נוסחה לנגזרת של חיבור פונקציות. פשוט נגזור כל פונקציה בנפרד ונחבר את הנגזרות.'''),

    ItemData(title: "נוסחה: (f(x) - g(x))' = f'(x) - g'(x)", content: '''נוסחה לנגזרת של חיסור פונקציות. פשוט נגזור כל פונקציה בנפרד ונחסיר את הנגזרות.'''),

    ItemData(title: "נוסחה: (g(x)f(x))’ = g’(x)f(x) + f’(x)g(x)", content: '''
נגזרת מכפלת פונקציות. חשוב מאוד לדעת לזהות מכפלת פונקציות.

מכפלת פונקציות יכולה להיראות ככה:
\\(x^{2} \\cdot \\sqrt{3x^{5}}\\)

למה? כי זו מכפלה של שתי פונקציות:
- \\(f(x) = x^2\\)
- \\(g(x) = \\sqrt{3x^5}\\)
'''),

    ItemData(title: "נוסחה: \\frac{f(x)}{g(x)} = \\frac{f'(x)g(x) - g'(x)f(x)}{(g(x))^2}", content: 'נוסחה חשובה לחילוק פונקציות.'),

    ItemData(title: "נוסחה: ((f(x))^{n})' = nf(x)^{n-1}f'(x)", content: 'כאשר פונקציה כלשהי מועלת בחזקה, יש לגזור לפי חוק זה.'),

    ItemData(title: "נוסחה: \\sqrt{x}' = \\frac{1}{2\\sqrt{x}}", content: 'זו הנגזרת של שורש רגיל.'),

    ItemData(title: "נוסחה: \\sqrt{f(x)}' = \\frac{f'(x)}{2\\sqrt{f(x)}}", content: '''כשיש פונקציה מתחת לשורש (ולא רק x), יש להשתמש בכלל השרשרת כפי שמופיע בנוסחה זו.'''),

    ItemData(title: "נוסחה: \\sin'(x) = \\cos(x)", content: 'הנגזרת של סינוס היא קוסינוס.'),

    ItemData(title: "נוסחה: \\cos'(x) = -\\sin(x)", content: 'הנגזרת של קוסינוס היא מינוס סינוס.'),

    ItemData(title: "נוסחה: \\tan'(x) = \\frac{1}{\\cos^2(x)}", content: 'נגזרת של טנגנס.'),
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
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Math.tex(
          formula,
          textStyle: TextStyle(fontSize: fontSize),
          mathStyle: MathStyle.display,
        ),
      );
    } else {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Text(
          text,
          style: TextStyle(fontSize: fontSize, height: 1.4),
          textAlign: TextAlign.right,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('נגזרות'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'כאן יופיע הטקסט הקבוע שבחרת עבור המסך הזה.',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
                                    color: _colorForKnowByHeart(item.knowByHeart),
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    ElevatedButton.icon(
                                      onPressed: () => _toggleKnowByHeart(index),
                                      icon: const Icon(Icons.psychology),
                                      label: Text(
                                        item.knowByHeart == KnowByHeartState.know
                                            ? 'יודע'
                                            : 'לא יודע',
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: _colorForKnowByHeart(item.knowByHeart),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    ElevatedButton.icon(
                                      onPressed: () => _togglePracticed(index),
                                      icon: const Icon(Icons.edit),
                                      label: Text(
                                        item.practiced == PracticedState.practiced
                                            ? 'תרגלתי'
                                            : 'לא תרגלתי',
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: _colorForPracticed(item.practiced),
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

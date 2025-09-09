    import 'package:flutter/material.dart';
    import 'package:fl_chart/fl_chart.dart';
    import 'package:math_expressions/math_expressions.dart';

    class Transformation {
      final String title;
      final String description;
      final String transformExpression;
      final String exampleFunction;

      Transformation({
        required this.title,
        required this.description,
        required this.transformExpression,
        required this.exampleFunction,
      });
    }

    class TransformationsStoryScreen extends StatefulWidget {
      const TransformationsStoryScreen({super.key});

      @override
      State<TransformationsStoryScreen> createState() =>
          _TransformationsStoryScreenState();
    }

    class _TransformationsStoryScreenState
        extends State<TransformationsStoryScreen> {
      final double xStart = -5, xEnd = 5, step = 0.1;
  /// מחליפה את f(...) בפונקציה שהוזנה ע"י המשתמש
String applyTransformation(String funcStr, String transformExpression) {
  final regex = RegExp(r'f\(([^()]*)\)');
  return transformExpression.replaceAllMapped(regex, (match) {
    final inner = match.group(1)!; // מה שיש בתוך הסוגריים
    // מחליפים את כל ה־x בפונקציה המקורית בערך החדש (inner)
    return "(${funcStr.replaceAll("x", "($inner)")})";
  });
}

      // 👇 כל התוכן המקורי שלך נשמר כאן במלואו
        final List<Transformation> _transformations = [
        Transformation(
          title: 'g(x) = f(x - 2)',
          description: '''"הזיזו את הפונקציה ב2 יחידות ימינה"
          איך למצוא?
          לוקחים את כל הפונקציה כולל אסימפטוטות, נקודות קיצון ונקודות חיתוך עם ציר X ומזיזים אותה 2 יחידות ימינה על ציר X.
          מה משתנה?
          ערכי X של נקודות קיצון/חיתוך עם הצירים/פיתול בפונקציה המקורית יגדלו ב-2(נוסיף להם 2 על מנת למצוא את הערכים לאחר ההזזה.
          )
          אסימפטוטת אנכיות יגדלו ב2, כלומר: אם X =1 הייתה אסימפטוטה אנכית של F(x) לG(x) תהיה אסימפטוטה אנכית ב X=3  (X=1+2=3)
          ''',
          transformExpression: 'f(x - 2)',
          exampleFunction: 'x^2',
        ),
            Transformation(
          title: 'g(x) = f(x + 2)',
          description: '''"הזיזו את הפונקציה ב2 יחידות שמאלה"
          איך למצוא?
          לוקחים את כל הפונקציה כולל אסימפטוטות, נקודות קיצון ונקודות חיתוך עם ציר X ומזיזים אותה 2 יחידות שמאלה על ציר X.
          מה משתנה?
          ערכי X של נקודות קיצון/חיתוך עם הצירים/פיתול בפונקציה המקורית יקטנו ב-2(נוריד להם 2 על מנת למצוא את הערכים לאחר ההזזה.
          )
          אסימפטוטת אנכיות יקטנו ב2, כלומר: אם X = -1 הייתה אסימפטוטה אנכית של F(x) לG(x) תהיה אסימפטוטה אנכית ב X=3  (X=1-2=-1)
          ''',
          transformExpression: 'f(x + 2)',
          exampleFunction: 'x^2',
        ),
            Transformation(
          title: 'g(x) = f(x) + n',
          description: '''"הזיזו את הפונקציה ב2 יחידות למעלה"
          איך למצוא?
          לוקחים את כל הפונקציה כולל אסימפטוטות, נקודות קיצון ונקודות חיתוך עם ציר Y ומזיזים אותה 2 יחידות למעלה על ציר Y.
          מה משתנה?
          ערכי Y של נקודות קיצון/חיתוך עם הצירים/פיתול בפונקציה המקורית יגדלו ב-2(נוסיף להם 2 על מנת למצוא את הערכים לאחר ההזזה.
          )
          אסימפטוטת אופקית יגדלו ב2, כלומר: אם y =1 הייתה אסימפטוטה אנכית של F(x) לG(x) תהיה אסימפטוטה אופקית ב y=3  (y=1+2=3)
          ''',
                transformExpression: 'f(x) + 2',
          exampleFunction: 'x + 1',
        ),
            Transformation(
          title: 'g(x) = f(x) - n',
          description: '''"הזיזו את הפונקציה ב2 יחידות למטה"
          איך למצוא?
          לוקחים את כל הפונקציה כולל אסימפטוטות, נקודות קיצון ונקודות חיתוך עם ציר Y ומזיזים אותה 2 יחידות למטה על ציר Y.
          מה משתנה?
          ערכי Y של נקודות קיצון/חיתוך עם הצירים/פיתול בפונקציה המקורית יקטנו ב-2(נוריד להם 2 על מנת למצוא את הערכים לאחר ההזזה.
          )
          אסימפטוטת אופקית יקטנו ב2, כלומר: אם y = -1 הייתה אסימפטוטה אנכית של F(x) לG(x) תהיה אסימפטוטה אופקית ב y= -1  (y=1-2= -1)
          ''',      transformExpression: 'f(x) - 2',
          exampleFunction: 'x + 1',
        ),
                Transformation(
          title: 'g(x) = f(nx)',
          description: 'הזזת הפונקציה ימינה ב-2 יחידות.',
          transformExpression: 'f(8x)',
          exampleFunction: 'x^2',
        ),
                    Transformation(
          title: 'g(x) = nf(x)',
          description: 'הזזת הפונקציה ימינה ב-2 יחידות.',
          transformExpression: '8f(x)',
          exampleFunction: 'x^2',
        ),
        Transformation(
          title: 'g(x) = -f(x)',
          description: '''"הפכו את הפונקציה (ביצעו שיקוף שלה ) ביחד לציר Y"
          איך למצוא?
    נעתיק את כל החצי שנמצא בצד החיובי של ציר X לציר השלילי שלו ואת כל החלק שנמצא בחלק השלילי של ציר איקס לחלק השלילי שלו. תחשבו ששמים מראה על ציר X החיובי ואיך זהה ייראה בצד השלילי, כנ"ל לגבי החלק השלילי שלו.      מה משתנה?
    ערכי Y של נקודות קיצון ונקודות חיתוך עם ציר X- נשארים קבועים
    ערכי X של נקודות קיצון ונקודות חיתוך עם ציר X- משנים את סימנם(מחיובי לשלילי או משלילי לחיובי)

    אסימפטוטות אופקיות- נשארות כמו שהן
    אסימפטוטות אנכיות- מתהפכות בסימן: אם הייתה ל f(x) אסימםטוטה אנכית ב X=1  תהיה לg(X) אסימםטוטה אנכית ב X=-1. ולהיפך
    הופכים את האסימפטוטה האנכית מחיובית לשלילית או משלילית לחיובית.      )
          ''',
          transformExpression: '-f(x)',
          exampleFunction: 'sin(x)',
        ),
            Transformation(
          title: 'g(x) = f(-x)',
    description: '''"הפכו את הפונקציה (ביצעו שיקוף שלה ) ביחד לציר X"
          איך למצוא?
    ניקח את הפונקציה המקורית ונהפוך אותה ביחס לציר X:  נקודות קיצון יהפכו ממינימום למקסימום או ממקסימום למינימום.
          מה משתנה?
        ומקסימום יהפכו למינימום נקודות קיצון מינימום יהפכו למקסימום- X נשאר קבוע Y הופך את הסימן שלו.
    אסימפטוטות אנכיות- נשארות כמו שהן
    אסימפטוטות אופקיות- מתהפכות בסימן: אם הייתה ל f(x) אסימםטוטה אופקית ב y=1  תהיה לg(X) אסימםטוטה אופקית בy=-1. ולהיפך
    הופכים את האסימפטוטה האופקית מחיובית לשלילית או משלילית לחיובית.      )
          ''',      transformExpression: 'f(-x)',
          exampleFunction: 'sin(x)',
        ),

        Transformation(
          title: 'g(x) = |f(x)|',
          description: '''"ערך מוחלט של הפונקציה"
          כל מה שנמצא מעל ציר X נשאר קבוע, מנקודות חיתוך עם ציר X כל מה שנמצא מתחת לציר X מועתק למעל ציר X כאילו שמנו מראה והעתקנו שיקוף של ציר X השלילי כלפי מעלה.
          מה משתנה?
          נקודות חיתוך עם ציר X הופכות גם הן לנקודות קיצון לפי השרטוט שימו לב לזה.
          
          ''',
          transformExpression: 'abs(f(x))',
          exampleFunction: 'x - 2',
        ),
        Transformation(
          title: 'g(x) = √f(x)',
          description: '''"שורש ריבועי של הפונקציה."
          ''',
          transformExpression: 'sqrt(f(x))',
          exampleFunction: 'x + 3',
        ),
        Transformation(
          title: 'g(x) = (f(x))^n',
          description: 'n  זוגי ',
          transformExpression: 'f(x)^2',
          exampleFunction: 'x - 1',
        ),
            Transformation(
          title: 'g(x) = (f(x))^n',
          description: 'n אי זוגי ',
          transformExpression: 'f(x)^3',
          exampleFunction: 'x - 1',
        ),
                Transformation(
          title: 'g(x) = \\frac{1}{f(x)}',
          description: 'n אי זוגי ',
          transformExpression: '(1)/(f(x))',
          exampleFunction: 'x - 1',
        ),
      ];

      late List<TextEditingController> _controllers;
      Map<int, List<FlSpot>> _originalPointsMap = {};
      Map<int, List<FlSpot>> _transformedPointsMap = {};
      Map<int, List<FlSpot>> _customTransformedPointsMap = {};
      Map<int, String?> _errors = {};
      List<bool> _expandedStates = [];
      Map<int, List<FlSpot>> _customOriginalPointsMap = {};
      Map<int, List<double>> _verticalAsymptotesMap = {};
      Map<int, List<double>> _horizontalAsymptotesMap = {};

      @override
      void initState() {
        super.initState();
        _controllers = List.generate(
          _transformations.length,
          (index) => TextEditingController(),
        );
        _expandedStates = List.filled(_transformations.length, false);
        for (int i = 0; i < _transformations.length; i++) {
          _calculateGraphs(i, _transformations[i].exampleFunction);
        }
      }

      @override
      void dispose() {
        for (var c in _controllers) {
          c.dispose();
        }
        super.dispose();
      }

      void _calculateGraphs(int index, String funcStr) {
        final parser = Parser();
        final context = ContextModel();
        final transformExp = _transformations[index].transformExpression;

        try {
          final originalExp = parser.parse(funcStr);
final exprStr = applyTransformation(funcStr, transformExp);
final transformedExp = parser.parse(exprStr);

          List<FlSpot> original = [];
          List<FlSpot> transformed = [];
          List<double> verticalAsymptotesX = [];
          double? lastY;

for (double x = xStart; x <= xEnd; x += step) {
  context.bindVariable(Variable('x'), Number(x));
  try {
    final yOrig = originalExp.evaluate(EvaluationType.REAL, context);
    final yTrans = transformedExp.evaluate(EvaluationType.REAL, context);

    if (yOrig.isFinite) original.add(FlSpot(x, yOrig));
    if (yTrans.isFinite && yTrans.abs() < 1e6) { // מגביל ערכים קיצוניים
      if (lastY != null && (yTrans - lastY!).abs() > 20) {
        verticalAsymptotesX.add(x);
      }
      transformed.add(FlSpot(x, yTrans));
      lastY = yTrans;
    } else {
      verticalAsymptotesX.add(x);
      lastY = null;
    }
  } catch (_) {
    verticalAsymptotesX.add(x);
    lastY = null;
  }
}

// אופקיות
double? yLeft, yRight;
try {
  context.bindVariable(Variable('x'), Number(xStart * 1000));
  yLeft = transformedExp.evaluate(EvaluationType.REAL, context);
  context.bindVariable(Variable('x'), Number(xEnd * 1000));
  yRight = transformedExp.evaluate(EvaluationType.REAL, context);
} catch (_) {}

List<double> horizontalAsymptotesY = [];
if (yLeft != null && yLeft.isFinite) horizontalAsymptotesY.add(yLeft);
if (yRight != null && yRight.isFinite) horizontalAsymptotesY.add(yRight);

setState(() {
  _originalPointsMap[index] = original;
  _transformedPointsMap[index] = transformed;
  _errors[index] = null;
  _customTransformedPointsMap.remove(index);
  _verticalAsymptotesMap[index] = verticalAsymptotesX;
  _horizontalAsymptotesMap[index] = horizontalAsymptotesY;
});


        } catch (e) {
          setState(() {
            _errors[index] = 'שגיאה בפונקציה לדוגמה.';
          });
        }
      }

      void _calculateCustomGraph(int index) {
        final inputFunc = _controllers[index].text.trim();
        if (inputFunc.isEmpty) {
          setState(() {
            _errors[index] = 'נא להזין פונקציה תקינה.';
            _customOriginalPointsMap.remove(index);
            _customTransformedPointsMap.remove(index);
          });
          return;
        }

        final parser = Parser();
        final context = ContextModel();
        final transformExp = _transformations[index].transformExpression;

        try {
          final originalExp = parser.parse(inputFunc);
final exprStr = applyTransformation(inputFunc, transformExp);
final transformedExp = parser.parse(exprStr);

          List<FlSpot> customOriginal = [];
          List<FlSpot> customTransformed = [];
          List<double> verticalAsymptotesX = [];
          double? lastY;

          for (double x = xStart; x <= xEnd; x += step) {
            context.bindVariable(Variable('x'), Number(x));
            try {
              final yOrig = originalExp.evaluate(EvaluationType.REAL, context);
              final yTrans = transformedExp.evaluate(EvaluationType.REAL, context);

              if (yOrig.isFinite) customOriginal.add(FlSpot(x, yOrig));
              if (yTrans.isFinite) {
                if (lastY != null && (yTrans - lastY!).abs() > 20) {
                  verticalAsymptotesX.add(x);
                }
                customTransformed.add(FlSpot(x, yTrans));
                lastY = yTrans;
              } else {
                verticalAsymptotesX.add(x);
                lastY = null;
              }
            } catch (_) {
              verticalAsymptotesX.add(x);
              lastY = null;
            }
          }

          // אופקיות
          double? yLeft, yRight;
          try {
            context.bindVariable(Variable('x'), Number(xStart * 1000));
            yLeft = transformedExp.evaluate(EvaluationType.REAL, context);
            context.bindVariable(Variable('x'), Number(xEnd * 1000));
            yRight = transformedExp.evaluate(EvaluationType.REAL, context);
          } catch (_) {}

          List<double> horizontalAsymptotesY = [];
          if (yLeft != null && yLeft.isFinite) horizontalAsymptotesY.add(yLeft);
          if (yRight != null && yRight.isFinite) horizontalAsymptotesY.add(yRight);

          setState(() {
            _customOriginalPointsMap[index] = customOriginal;
            _customTransformedPointsMap[index] = customTransformed;
            _errors[index] = null;
            _verticalAsymptotesMap[index] = verticalAsymptotesX;
            _horizontalAsymptotesMap[index] = horizontalAsymptotesY;
          });
        } catch (e) {
          setState(() {
            _errors[index] = 'שגיאה בפונקציה שהוזנה.';
            _customOriginalPointsMap.remove(index);
            _customTransformedPointsMap.remove(index);
          });
        }
      }

      Widget _buildGraph(
        List<FlSpot> points,
        Color color, {
        List<double>? verticalAsymptotes,
        List<double>? horizontalAsymptotes,
      }) {
        final List<LineChartBarData> lines = [
          LineChartBarData(
            spots: [FlSpot(xStart, 0), FlSpot(xEnd, 0)],
            isCurved: false,
            color: Colors.black,
            barWidth: 1,
            dotData: FlDotData(show: false),
          ),
          LineChartBarData(
            spots: [FlSpot(0, -10), FlSpot(0, 10)],
            isCurved: false,
            color: Colors.black,
            barWidth: 1,
            dotData: FlDotData(show: false),
          ),
          LineChartBarData(
            spots: points,
            isCurved: true,
            color: color,
            barWidth: 2,
            dotData: FlDotData(show: false),
          ),
        ];

        if (verticalAsymptotes != null) {
          for (final x in verticalAsymptotes) {
            lines.add(LineChartBarData(
              spots: [FlSpot(x, -10), FlSpot(x, 10)],
              isCurved: false,
              color: Colors.red,
              dashArray: [5, 5],
              barWidth: 1,
              dotData: FlDotData(show: false),
            ));
          }
        }

        if (horizontalAsymptotes != null) {
          for (final y in horizontalAsymptotes) {
            lines.add(LineChartBarData(
              spots: [FlSpot(xStart, y), FlSpot(xEnd, y)],
              isCurved: false,
              color: Colors.blue,
              dashArray: [5, 5],
              barWidth: 1,
              dotData: FlDotData(show: false),
            ));
          }
        }

        return SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: xStart,
              maxX: xEnd,
              minY: -10,
              maxY: 10,
              lineBarsData: lines,
              borderData: FlBorderData(show: false),
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
            ),
          ),
        );
      }

      Widget _buildExpandedContent(int index) {
        final exampleOrig = _originalPointsMap[index] ?? [];
        final transformed = _transformedPointsMap[index] ?? [];
        final customOrig = _customOriginalPointsMap[index] ?? [];
        final customTrans = _customTransformedPointsMap[index] ?? [];

        final vertical = _verticalAsymptotesMap[index] ?? [];
        final horizontal = _horizontalAsymptotesMap[index] ?? [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Text(_transformations[index].description),
            const SizedBox(height: 8),
            Text("פונקציה לדוגמה: f(x) = ${_transformations[index].exampleFunction}"),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Column(children: [
                  const Text("מקורית"),
                  _buildGraph(exampleOrig, Colors.grey),
                ])),
                const SizedBox(width: 8),
                Expanded(child: Column(children: [
                  const Text("טרנספורמציה"),
                  _buildGraph(transformed, Colors.deepPurple,
                      verticalAsymptotes: vertical,
                      horizontalAsymptotes: horizontal),
                ])),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controllers[index],
              decoration: InputDecoration(
                labelText: 'הזן פונקציה משלך',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: () => _calculateCustomGraph(index),
                ),
              ),
            ),
            if (_errors[index] != null) Text(_errors[index]!, style: const TextStyle(color: Colors.red)),
            if (customOrig.isNotEmpty && customTrans.isNotEmpty)
              Row(
                children: [
                  Expanded(child: Column(children: [
                    const Text("פונקציה מותאמת"),
                    _buildGraph(customOrig, Colors.green),
                  ])),
                  const SizedBox(width: 8),
                  Expanded(child: Column(children: [
                    const Text("טרנספורמציה מותאמת"),
                    _buildGraph(customTrans, Colors.orange,
                        verticalAsymptotes: vertical,
                        horizontalAsymptotes: horizontal),
                  ])),
                ],
              ),
          ],
        );
      }

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('טרנספורמציות של פונקציות'),
            backgroundColor: Colors.deepOrange,
          ),
          body: ListView.builder(
            itemCount: _transformations.length,
            itemBuilder: (context, index) {
              return ExpansionTile(
                title: Text(
                  _transformations[index].title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.right,
                ),
                initiallyExpanded: _expandedStates[index],

                onExpansionChanged: (expanded) {
                  setState(() {
                    _expandedStates[index] = expanded;
                    if (expanded) {
          _calculateGraphs(index, _transformations[index].exampleFunction);
        }
                  });
                },
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: _buildExpandedContent(index),
                  )
                ],
              );
            },
          ),
        );
      }
    }

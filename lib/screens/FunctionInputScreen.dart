import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:math_expressions/math_expressions.dart';

class FunctionTransformScreen extends StatefulWidget {
  const FunctionTransformScreen({super.key});

  @override
  State<FunctionTransformScreen> createState() => _FunctionTransformScreenState();
}

class _FunctionTransformScreenState extends State<FunctionTransformScreen> {
  final _funcController = TextEditingController(text: '(x^2 - 1)/(x - 1)');
  final _transformController = TextEditingController(text: '2 * f(x) + 3 * x');

  String? _error;
  List<FlSpot> _points = [];

  final double xStart = -5;
  final double xEnd = 5;
  final double step = 0.1;

  void _calculate() {
    final parser = Parser();

    try {
      // parse the original function
      final originalExp = parser.parse(_funcController.text);
      final context = ContextModel();

      // get the transform expression string
      String transformStr = _transformController.text;

      // We need to replace all instances of f(x) in transformStr with (original function)
      // For safety, add parentheses around original function string
      final originalFuncStr = '(${_funcController.text})';

      // replace f(x) with originalFuncStr
      transformStr = transformStr.replaceAll('f(x)', originalFuncStr);

      // parse the transform expression
      final transformExp = parser.parse(transformStr);

      List<FlSpot> spots = [];

      for (double x = xStart; x <= xEnd; x += step) {
        context.bindVariable(Variable('x'), Number(x));
        final y = transformExp.evaluate(EvaluationType.REAL, context);

        if (y.isFinite) {
          spots.add(FlSpot(x, y));
        }
      }

      setState(() {
        _points = spots;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = 'שגיאה בביטוי, אנא בדוק את הקלטים.';
        _points = [];
      });
    }
  }

  @override
  void dispose() {
    _funcController.dispose();
    _transformController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('הזנת פונקציה וטרנספורמציה'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'הכנס פונקציה f(x) וטרנספורמציה המכילה f(x)',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _funcController,
              decoration: const InputDecoration(
                labelText: 'פונקציה f(x)',
                border: OutlineInputBorder(),
                hintText: '(x^2 - 1)/(x - 1)',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _transformController,
              decoration: const InputDecoration(
                labelText: 'טרנספורמציה (לדוגמה: 2*f(x) + 3*x)',
                border: OutlineInputBorder(),
                hintText: '2 * f(x) + 3 * x',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('חשב וצייר גרף'),
            ),
            const SizedBox(height: 16),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            if (_points.isNotEmpty)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: LineChart(
                    LineChartData(
                      lineBarsData: [
                        LineChartBarData(
                          spots: _points,
                          isCurved: false,
                          dotData: FlDotData(show: false),
                          color: Colors.deepPurple,
                          barWidth: 3,
                        ),
                      ],
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: true, reservedSize: 30),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                        ),
                      ),
                      borderData: FlBorderData(show: true),
                      gridData: FlGridData(show: true),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

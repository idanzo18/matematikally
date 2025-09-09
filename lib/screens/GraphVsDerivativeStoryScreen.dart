import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:math_expressions/math_expressions.dart';

class GraphVsDerivativeStoryScreen extends StatefulWidget {
  const GraphVsDerivativeStoryScreen({Key? key}) : super(key: key);

  @override
  State<GraphVsDerivativeStoryScreen> createState() => _FunctionAndDerivativeScreenState();
}

class _FunctionAndDerivativeScreenState extends State<GraphVsDerivativeStoryScreen> {
  final double xStart = -5;
  final double xEnd = 5;
  final double step = 0.1;

  final String functionStr = 'x^2 + 3*x + 2';
  String derivativeStr = '';

  List<FlSpot> functionPoints = [];
  List<FlSpot> derivativePoints = [];

  @override
  void initState() {
    super.initState();
    _calculateFunctionAndDerivative();
  }

  void _calculateFunctionAndDerivative() {
    final parser = Parser();
    final context = ContextModel();

    try {
      final exp = parser.parse(functionStr);
      final expDerivative = exp.derive('x').simplify();

      derivativeStr = expDerivative.toString();

      List<FlSpot> funcSpots = [];
      List<FlSpot> derivSpots = [];

      for (double x = xStart; x <= xEnd; x += step) {
        context.bindVariable(Variable('x'), Number(x));
        final y = exp.evaluate(EvaluationType.REAL, context);
        final dy = expDerivative.evaluate(EvaluationType.REAL, context);

        if (y.isFinite && dy.isFinite) {
          funcSpots.add(FlSpot(x, y));
          derivSpots.add(FlSpot(x, dy));
        }
      }

      setState(() {
        functionPoints = funcSpots;
        derivativePoints = derivSpots;
      });
    } catch (e) {
      setState(() {
        functionPoints = [];
        derivativePoints = [];
        derivativeStr = 'שגיאה בנגזרת';
      });
    }
  }

  Widget _buildGraph(List<FlSpot> points, Color color) {
    return LineChart(
      LineChartData(
        minX: xStart,
        maxX: xEnd,
        lineBarsData: [
          LineChartBarData(
            spots: points,
            isCurved: true,
            color: color,
            barWidth: 3,
            dotData: FlDotData(show: false),
          ),
        ],
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            axisNameWidget: const Text('Y', style: TextStyle(fontWeight: FontWeight.bold)),
            axisNameSize: 24,
            sideTitles: SideTitles(showTitles: true, reservedSize: 40),
          ),
          bottomTitles: AxisTitles(
            axisNameWidget: const Text('X', style: TextStyle(fontWeight: FontWeight.bold)),
            axisNameSize: 24,
            sideTitles: SideTitles(showTitles: true, reservedSize: 30),
          ),
        ),
        gridData: FlGridData(show: false),
        borderData: FlBorderData(
          show: true,
          border: const Border(
            bottom: BorderSide(color: Colors.black, width: 2),
            left: BorderSide(color: Colors.black, width: 2),
            top: BorderSide(color: Colors.transparent),
            right: BorderSide(color: Colors.transparent),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // רקע נקי
      appBar: AppBar(
        title: const Text('פונקציה ונגזרת'),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: Row(
                children: [
                  // גרף נגזרת
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'נגזרת: $derivativeStr',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Expanded(child: _buildGraph(derivativePoints, Colors.red)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // גרף פונקציה
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'פונקציה: $functionStr',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Expanded(child: _buildGraph(functionPoints, Colors.blue)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // טקסט תיאורטי מתחת לגרפים
            Expanded(
              flex: 3,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'הסבר תיאורטי:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '''
כאן תוכל להוסיף תוכן תיאורטי, משפטים מתמטיים, הסברים מילוליים, או דוגמאות נוספות.
המסך מותאם לתוכן ארוך וניתן לגלול בחופשיות.
                      ''',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

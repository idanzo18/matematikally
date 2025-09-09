import 'package:flutter/material.dart';
import 'package:matematikally/screens/WhyIFailScreen.dart';
import 'package:matematikally/screens/yearboard.dart';

class LearningOptimizationScreen extends StatefulWidget {
  const LearningOptimizationScreen({super.key});

  @override
  State<LearningOptimizationScreen> createState() => _LearningOptimizationScreenState();
}

class _LearningOptimizationScreenState extends State<LearningOptimizationScreen> {
  int _selectedIndex = -1;

  final String _mainText = '''
בס"ד

המסך הבא עוזר לך לייעל את הלמידה שלך באמצעות כלים חכמים.
בחר אחת מהאופציות למטה כדי להעמיק:

- תכנון לו"ז למידה עצמאי
- סימולציות והכוונה
- ועוד בקרוב...
''';

  Widget _buildSelectedScreen() {
    switch (_selectedIndex) {
      case 0:
        return const YearBoard();
      case 1:
        return const WhyIFailScreen();
      case 2:
        return const Center(
          child: Text(
            'כאן תבוא אפשרות שלישית',
            style: TextStyle(fontSize: 20),
          ),
        );
      case 3:
        return const Center(
          child: Text(
            'כאן תבוא אפשרות רביעית',
            style: TextStyle(fontSize: 20),
          ),
        );
      default:
        return Container(
          width: double.infinity,
          color: Colors.blue.shade50,
          padding: const EdgeInsets.all(20),
          child: Text(
            _mainText,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 16),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ייעול הלמידה'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildSelectedScreen(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex == -1 ? 0 : _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'לו"ז עצמאי',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: 'סימולציות',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb),
            label: 'כלי נוסף',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_graph),
            label: 'נתונים',
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:matematikally/screens/NewSimulation.dart';
import 'package:matematikally/screens/SimulationTimerScreen.dart';
import 'package:matematikally/screens/ViewSimulation.dart' hide NewSimulation;

class TimeManagementScreen extends StatelessWidget {
  const TimeManagementScreen({super.key});

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('עמידה בזמנים')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Align(
              alignment: Alignment.topRight,
              child: Text(
                'בס״ד',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 50),

            // Centered buttons
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildButton(
                      context,
                      'דיווח סימולציה חדשה',
                      const NewSimulation(),
                    ),
                    const SizedBox(height: 12),
                    _buildButton(
                      context,
                      'לצפייה בפרטי סימולציות קודמות',
                      const ViewSimulation(),
                    ),
                    const SizedBox(height: 12),
                    _buildButton(
                      context,
                      'דיווח שאלה חדשה',
                      const NewSimulation(),
                    ),
                    const SizedBox(height: 12),
                    _buildButton(
                      context,
                      'לצפייה בדיווחים על שאלות שפתרתי',
                      const NewSimulation(),
                    ),
                    const SizedBox(height: 12),
                    _buildButton(
                      context,
                      'הסטטיסטיקות והמסקנות שלי',
                      const NewSimulation(),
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

  Widget _buildButton(BuildContext context, String label, Widget targetScreen) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _navigate(context, targetScreen),
        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}


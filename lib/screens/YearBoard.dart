import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:material_hebrew_date_picker/material_hebrew_date_picker.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class YearBoard extends StatefulWidget {
  const YearBoard({super.key});

  @override
  State<YearBoard> createState() => _YearBoardState();
}

class _YearBoardState extends State<YearBoard> {
  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  late final Box notesBox;

  @override
  void initState() {
    super.initState();
    notesBox = Hive.box('notes');
    tz.initializeTimeZones();
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await notificationsPlugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
  }

  Future<void> _scheduleNotification(
      DateTime date, String title, String? repeat) async {
    final tzDateTime = tz.TZDateTime.from(date, tz.local);
    final androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      importance: Importance.max,
      priority: Priority.high,
    );
    final notificationDetails = NotificationDetails(android: androidDetails);

    await notificationsPlugin.zonedSchedule(
      date.millisecondsSinceEpoch ~/ 1000,
      'אירוע מתוזמן',
      title,
      tzDateTime,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: repeat == 'daily'
          ? DateTimeComponents.time
          : repeat == 'weekly'
              ? DateTimeComponents.dayOfWeekAndTime
              : null,
    );
  }

  void _openNoteDialog(DateTime date) {
    final key = date.toIso8601String();
    final existing = notesBox.get(key, defaultValue: {}) as Map?;
    final controller = TextEditingController(text: existing?['text'] ?? '');
    int alertState = existing?['alertState'] ?? 0;
    String? repeatType = existing?['repeatType'];

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          title: Text('אירוע ל־${date.toLocal().toString().split(' ')[0]}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'הערה'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: alertState == 1
                      ? Colors.green
                      : alertState == 2
                          ? Colors.red
                          : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    alertState = (alertState + 1) % 3;
                  });
                  if (alertState == 1) {
                    showDialog(
                      context: context,
                      builder: (_) => SimpleDialog(
                        title: const Text('התראה כל:'),
                        children: [
                          SimpleDialogOption(
                              child: const Text('כל שעה'),
                              onPressed: () {
                                repeatType = 'hourly';
                                Navigator.pop(context);
                              }),
                          SimpleDialogOption(
                              child: const Text('כל יום'),
                              onPressed: () {
                                repeatType = 'daily';
                                Navigator.pop(context);
                              }),
                          SimpleDialogOption(
                              child: const Text('כל שבוע'),
                              onPressed: () {
                                repeatType = 'weekly';
                                Navigator.pop(context);
                              }),
                        ],
                      ),
                    );
                  }
                },
                child: const Text('שנה מצב התראה'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await notesBox.put(key, {
                  'text': controller.text,
                  'alertState': alertState,
                  'repeatType': repeatType,
                });
                if (alertState == 1 && controller.text.isNotEmpty) {
                  await _scheduleNotification(date, controller.text, repeatType);
                }
                Navigator.pop(context);
              },
              child: const Text('שמור'),
            ),
          ],
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('לוח שנה עברי‑לועזי')),
      body: Center(
        child: SizedBox(
          height: 500,
          width: double.infinity,
          child: MaterialHebrewDatePicker(
            hebrewFormat: true,
            initialDate: DateTime.now(),
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            onDateChange: (date) {
              _openNoteDialog(date);
            },
          ),
        ),
      ),
    );
  }
}

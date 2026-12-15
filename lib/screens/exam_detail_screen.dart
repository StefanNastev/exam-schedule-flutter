import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  String get remainingTime {
    final difference = exam.dateTime.difference(DateTime.now());

    if (difference.isNegative) {
      return 'Испитот е завршен';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }

  Widget detailRow(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(label),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final date = exam.dateTime;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Icon(
                Icons.school,
                size: 64,
                color: Colors.teal,
              ),
              const SizedBox(height: 16),
              Text(
                exam.subject,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Column(
                  children: [
                    detailRow(
                      Icons.calendar_today,
                      'Датум',
                      '${date.day}.${date.month}.${date.year}',
                    ),
                    const Divider(),
                    detailRow(
                      Icons.access_time,
                      'Време',
                      '${date.hour.toString().padLeft(2, '0')}:'
                      '${date.minute.toString().padLeft(2, '0')}',
                    ),
                    const Divider(),
                    detailRow(
                      Icons.location_on,
                      'Простории',
                      exam.rooms.join(', '),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Card(
                color: exam.isPast
                    ? Colors.grey.shade200
                    : Colors.teal.shade100,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(Icons.timer_outlined, size: 36),
                      const SizedBox(height: 10),
                      const Text(
                        'Преостанато време',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        remainingTime,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

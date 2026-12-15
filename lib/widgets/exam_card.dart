import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final date = exam.dateTime;
    final color = exam.isPast ? Colors.grey : Colors.teal;

    final formattedDate =
        '${date.day}.${date.month}.${date.year}';

    final formattedTime =
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';

    return Card(
      color: exam.isPast
          ? Colors.grey.shade200
          : Colors.teal.shade50,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: color),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_today, color: color, size: 18),
                  const SizedBox(width: 8),
                  Text(formattedDate),
                  const SizedBox(width: 20),
                  Icon(Icons.access_time, color: color, size: 18),
                  const SizedBox(width: 8),
                  Text(formattedTime),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.location_on, color: color, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                exam.isPast ? 'Поминат испит' : 'Претстоен испит',
                style: TextStyle(
                  color: exam.isPast
                      ? Colors.grey.shade700
                      : Colors.teal.shade800,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

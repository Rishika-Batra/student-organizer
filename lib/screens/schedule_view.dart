import 'package:flutter/material.dart';
import '../models/schedule.dart';

class ScheduleView extends StatelessWidget {
  final List<ScheduleItem> scheduleList;

  const ScheduleView({super.key, required this.scheduleList});

  void _showSubjectDetails(BuildContext context, ScheduleItem item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(item.subjectName),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.access_time, size: 16),
                const SizedBox(width: 8),
                Text(item.time),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Details:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(item.details),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('CLOSE'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: scheduleList.length,
        itemBuilder: (context, index) {
          final item = scheduleList[index];
          return GestureDetector(
            onTap: () => _showSubjectDetails(context, item),
            child: Card(
              color: Colors.indigo.shade50,
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.indigo,
                      radius: 20,
                      child: Icon(Icons.book, color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.subjectName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.time,
                      style: TextStyle(color: Colors.grey[700], fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

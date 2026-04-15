import 'package:flutter/material.dart';
import '../models/task.dart';
import 'package:intl/intl.dart';

class TasksView extends StatelessWidget {
  final List<Task> tasks;
  final Function(String) onToggleTask;
  final Function(Task) onAddTask;
  final int scheduleCount;

  const TasksView({
    super.key,
    required this.tasks,
    required this.onToggleTask,
    required this.onAddTask,
    required this.scheduleCount,
  });

  @override
  Widget build(BuildContext context) {
    final int totalTasks = tasks.length;
    final int completedTasks = tasks.where((t) => t.isCompleted).length;

    return Column(
      children: [
        // Dashboard Summary Cards
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSummaryCard(context, 'Total\nTasks', totalTasks.toString(), Colors.blue),
              _buildSummaryCard(context, 'Completed', completedTasks.toString(), Colors.green),
              _buildSummaryCard(context, 'Today\'s\nClasses', scheduleCount.toString(), Colors.orange),
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: task.isCompleted ? Colors.green : Colors.grey[300],
                    child: Icon(
                      task.isCompleted ? Icons.check : Icons.pending_actions,
                      color: task.isCompleted ? Colors.white : Colors.indigo,
                    ),
                  ),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(task.description),
                      const SizedBox(height: 4),
                      Text(
                        'Due: ${DateFormat.yMd().format(task.dueDate)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  trailing: Checkbox(
                    value: task.isCompleted,
                    onChanged: (val) => onToggleTask(task.id),
                  ),
                  onTap: () => onToggleTask(task.id),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: () async {
              final newTask = await Navigator.pushNamed(context, '/addTask');
              if (newTask != null && newTask is Task) {
                onAddTask(newTask);
              }
            },
            icon: const Icon(Icons.add),
            label: const Text('Add New Task'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(BuildContext context, String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

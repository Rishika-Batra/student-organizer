import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/schedule.dart';
import '../models/note.dart';
import 'tasks_view.dart';
import 'schedule_view.dart';
import 'notes_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Global state for simplicity, to be passed to views
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Math Assignment',
      description: 'Complete calculus problems 1-10',
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
    Task(
      id: '2',
      title: 'Physics Lab Report',
      description: 'Write conclusion for pendulum experiment',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      isCompleted: true,
    ),
  ];

  final List<ScheduleItem> _scheduleList = [
    ScheduleItem(id: '1', subjectName: 'Mathematics', time: '09:00 AM', details: 'Room 302, Prof. Smith'),
    ScheduleItem(id: '2', subjectName: 'Physics', time: '11:00 AM', details: 'Lab 1, Prof. Johnson'),
    ScheduleItem(id: '3', subjectName: 'Computer Science', time: '01:00 PM', details: 'Room 101, Prof. Davis'),
    ScheduleItem(id: '4', subjectName: 'Literature', time: '03:00 PM', details: 'Room 205, Prof. Miller'),
  ];

  final List<Note> _notes = [
    Note(id: '1', content: 'Don\'t forget to buy library card', createdAt: DateTime.now()),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _addTask(Task task) {
    setState(() {
      _tasks.add(task);
    });
  }

  void _toggleTaskStatus(String id) {
    setState(() {
      final taskIndex = _tasks.indexWhere((t) => t.id == id);
      if (taskIndex != -1) {
        _tasks[taskIndex].isCompleted = !_tasks[taskIndex].isCompleted;
      }
    });
  }

  void _addNote(String content) {
    setState(() {
      _notes.add(Note(
        id: DateTime.now().toString(),
        content: content,
        createdAt: DateTime.now(),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      TasksView(
        tasks: _tasks,
        onToggleTask: _toggleTaskStatus,
        onAddTask: (task) => _addTask(task),
        scheduleCount: _scheduleList.length,
      ),
      ScheduleView(scheduleList: _scheduleList),
      NotesView(notes: _notes, onAddNote: _addNote),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Student Organizer'),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.note),
            label: 'Notes',
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const SmartStudentApp());
}

// ─────────────────────────── MODELS ───────────────────────────

class Task {
  String id;
  String title;
  String description;
  DateTime dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    this.isCompleted = false,
  });
}

class ScheduleItem {
  String subject;
  String time;
  String room;
  String professor;
  Color color;

  ScheduleItem({
    required this.subject,
    required this.time,
    required this.room,
    required this.professor,
    required this.color,
  });
}

class Note {
  String id;
  String content;
  DateTime createdAt;

  Note({
    required this.id,
    required this.content,
    required this.createdAt,
  });
}

// ─────────────────────────── APP STATE ───────────────────────────

class AppState extends ChangeNotifier {
  List<Task> tasks = [
    Task(
      id: '1',
      title: 'Math Assignment',
      description: 'Complete exercises from Chapter 5 – Calculus',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      isCompleted: false,
    ),
    Task(
      id: '2',
      title: 'Physics Lab Report',
      description: 'Write up the pendulum experiment results',
      dueDate: DateTime.now().add(const Duration(days: 4)),
      isCompleted: true,
    ),
    Task(
      id: '3',
      title: 'History Essay',
      description: 'Essay on World War II economic impact, 1500 words',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      isCompleted: false,
    ),
  ];

  List<ScheduleItem> schedule = [
    ScheduleItem(subject: 'Mathematics',  time: '08:00 – 09:30', room: 'Room 201', professor: 'Dr. Sharma',  color: const Color(0xFFE8192C)),
    ScheduleItem(subject: 'Physics',      time: '09:45 – 11:15', room: 'Lab 102',  professor: 'Prof. Gupta', color: const Color(0xFFC4001A)),
    ScheduleItem(subject: 'English',      time: '11:30 – 13:00', room: 'Room 305', professor: 'Ms. Verma',   color: const Color(0xFFFF4455)),
    ScheduleItem(subject: 'History',      time: '14:00 – 15:30', room: 'Room 401', professor: 'Mr. Khan',    color: const Color(0xFF8B0010)),
    ScheduleItem(subject: 'Chemistry',    time: '15:45 – 17:00', room: 'Lab 203',  professor: 'Dr. Patel',   color: const Color(0xFFFF2D44)),
    ScheduleItem(subject: 'Computer Sc.', time: '17:15 – 18:30', room: 'Lab 301',  professor: 'Prof. Singh', color: const Color(0xFFFF6070)),
  ];

  List<Note> notes = [
    Note(id: '1', content: 'Remember to submit the scholarship form before Friday!', createdAt: DateTime.now().subtract(const Duration(hours: 3))),
    Note(id: '2', content: 'Physics formula: F = ma. Memorise all kinematic equations.',  createdAt: DateTime.now().subtract(const Duration(days: 1))),
  ];

  void addTask(Task task) {
    tasks.add(task);
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      tasks[index].isCompleted = !tasks[index].isCompleted;
      notifyListeners();
    }
  }

  void addNote(Note note) {
    notes.insert(0, note);
    notifyListeners();
  }

  void deleteNote(String id) {
    notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  int get totalTasks     => tasks.length;
  int get completedTasks => tasks.where((t) => t.isCompleted).length;
  int get todaySchedule  => schedule.length;
}

// ─────────────────────────── THEME ───────────────────────────

class AppTheme {
  static const Color bg      = Color(0xFF080608);
  static const Color surface = Color(0xFF100C0E);
  static const Color card    = Color(0xFF180F12);
  static const Color card2   = Color(0xFF1F1318);

  static const Color primary  = Color(0xFFE8192C);
  static const Color primary2 = Color(0xFFFF4D5E);
  static const Color deepRed  = Color(0xFF8B0010);
  static const Color crimson  = Color(0xFFC4001A);

  static const Color textPrimary   = Color(0xFFF5ECED);
  static const Color textSecondary = Color(0xFFA08688);
  static const Color textTertiary  = Color(0xFF5A3A3E);

  static const Color borderDefault = Color(0x1FE8192C);
  static const Color borderHover   = Color(0x47E8192C);

  static const List<Color> noteColors = [
    Color(0xFFE8192C),
    Color(0xFFC4001A),
    Color(0xFFFF4455),
    Color(0xFF8B0010),
  ];

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: primary,
          secondary: primary2,
          surface: surface,
          onPrimary: Colors.white,
          onSurface: textPrimary,
        ),
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
          iconTheme: IconThemeData(color: textPrimary),
        ),
        textTheme: const TextTheme(
          bodyLarge:  TextStyle(color: textPrimary),
          bodyMedium: TextStyle(color: textSecondary),
          bodySmall:  TextStyle(color: textTertiary),
        ),
        cardTheme: CardThemeData(
          color: card,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: borderDefault),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        datePickerTheme: DatePickerThemeData(
          backgroundColor: card,
          headerBackgroundColor: primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      );
}

// ─────────────────────────── MAIN APP ───────────────────────────

final _appState = AppState();

class SmartStudentApp extends StatelessWidget {
  const SmartStudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) => MaterialApp(
        title: 'Smart Student',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        initialRoute: '/',
        routes: {
          '/':          (_) => const HomeScreen(),
          '/add-task':  (_) => const AddTaskScreen(),
          '/add-note':  (_) => const AddNoteScreen(),
        },
      ),
    );
  }
}

// ─────────────────────────── HOME SCREEN ───────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  final List<Widget> _screens = const [
    DashboardTab(),
    TasksTab(),
    ScheduleTab(),
    NotesTab(),
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    if (index == _currentIndex) return;
    _fadeController.reset();
    setState(() => _currentIndex = index);
    _fadeController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(opacity: _fadeAnim, child: _screens[_currentIndex]),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.dashboard_rounded,      'label': 'Home'},
      {'icon': Icons.task_alt_rounded,       'label': 'Tasks'},
      {'icon': Icons.calendar_month_rounded, 'label': 'Schedule'},
      {'icon': Icons.sticky_note_2_rounded,  'label': 'Notes'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20)],
        border: const Border(top: BorderSide(color: AppTheme.borderDefault, width: 1)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final selected = _currentIndex == i;
              return GestureDetector(
                onTap: () => _onTabTapped(i),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? AppTheme.primary.withOpacity(0.15) : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: selected
                        ? Border.all(color: AppTheme.primary.withOpacity(0.25))
                        : null,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[i]['icon'] as IconData,
                        color: selected ? AppTheme.primary : AppTheme.textSecondary,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[i]['label'] as String,
                        style: TextStyle(
                          color: selected ? AppTheme.primary : AppTheme.textSecondary,
                          fontSize: 11,
                          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────── DASHBOARD TAB ───────────────────────────

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 190,
              pinned: true,
              backgroundColor: AppTheme.bg,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF2A0810), Color(0xFF0E0608)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -30,
                        top: -30,
                        child: Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.primary.withOpacity(0.10),
                          ),
                        ),
                      ),
                      Positioned(
                        left: -20,
                        bottom: -40,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.deepRed.withOpacity(0.08),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                AppTheme.primary.withOpacity(0.4),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                                  ),
                                  alignment: Alignment.center,
                                  child: const Text(
                                    'S',
                                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Good morning,', style: TextStyle(color: Colors.white54, fontSize: 12)),
                                    Text('Student!', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 0.3)),
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: AppTheme.primary.withOpacity(0.25)),
                                  ),
                                  child: Text(
                                    _todayLabel(),
                                    style: TextStyle(color: AppTheme.primary.withOpacity(0.9), fontSize: 11, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Overview', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _StatCard(label: 'Total Tasks',     value: '${_appState.totalTasks}',     icon: Icons.list_alt_rounded,    color: AppTheme.primary)),
                        const SizedBox(width: 12),
                        Expanded(child: _StatCard(label: 'Completed',       value: '${_appState.completedTasks}', icon: Icons.check_circle_rounded, color: AppTheme.primary2)),
                        const SizedBox(width: 12),
                        Expanded(child: _StatCard(label: "Today's Classes", value: '${_appState.todaySchedule}',  icon: Icons.school_rounded,       color: AppTheme.deepRed)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _ProgressCard(),
                    const SizedBox(height: 24),
                    const Text('Pending Tasks', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ..._appState.tasks
                        .where((t) => !t.isCompleted)
                        .take(3)
                        .map((task) => _DashboardTaskTile(task: task)),
                    if (_appState.tasks.where((t) => !t.isCompleted).isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Text('🎉 All tasks done!', style: TextStyle(color: AppTheme.textSecondary, fontSize: 16)),
                        ),
                      ),
                    const SizedBox(height: 24),
                    const Text('Latest Notes', style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ..._appState.notes.take(2).map((note) => _DashboardNoteTile(note: note)),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _todayLabel() {
    final d = DateTime.now();
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${months[d.month - 1]} ${d.day}';
  }
}

// ─────────────────────────── DASHBOARD WIDGETS ───────────────────────────

class _ProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final total     = _appState.totalTasks;
    final completed = _appState.completedTasks;
    final pct       = total == 0 ? 0.0 : completed / total;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Task Progress', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
              Text('${(pct * 100).round()}%', style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 6,
              backgroundColor: AppTheme.primary.withOpacity(0.1),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 10),
          Text(value, style: TextStyle(color: color, fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
        ],
      ),
    );
  }
}

class _DashboardTaskTile extends StatelessWidget {
  final Task task;
  const _DashboardTaskTile({required this.task});

  @override
  Widget build(BuildContext context) {
    final daysLeft = task.dueDate.difference(DateTime.now()).inDays;
    final isUrgent = daysLeft <= 2;
    final accentColor = isUrgent ? const Color(0xFFE8192C) : const Color(0xFF8B0010);

    return DefaultTextStyle(
      style: const TextStyle(color: Color(0xFFF5ECED)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF221318),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0x44E8192C)),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left accent bar
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(14),
                    bottomLeft: Radius.circular(14),
                  ),
                ),
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      // Icon bubble
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          isUrgent ? Icons.warning_amber_rounded : Icons.assignment_outlined,
                          color: accentColor,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RichText(
                              text: TextSpan(
                                text: task.title,
                                style: const TextStyle(
                                  color: Color(0xFFF5ECED),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  fontFamily: 'Georgia',
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            RichText(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              text: TextSpan(
                                text: task.description,
                                style: const TextStyle(
                                  color: Color(0xFFA08688),
                                  fontSize: 12,
                                  fontFamily: 'Georgia',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Days badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: accentColor.withOpacity(0.4)),
                        ),
                        child: RichText(
                          text: TextSpan(
                            text: daysLeft == 0
                                ? 'Today'
                                : daysLeft < 0
                                    ? 'Overdue'
                                    : '$daysLeft d',
                            style: TextStyle(
                              color: isUrgent
                                  ? const Color(0xFFFF4D5E)
                                  : const Color(0xFFE8192C),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Georgia',
                            ),
                          ),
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

class _DashboardNoteTile extends StatelessWidget {
  final Note note;
  const _DashboardNoteTile({required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A0A0E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x33E8192C)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.note_rounded, color: Color(0xFFE8192C), size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                text: note.content,
                style: const TextStyle(
                  color: Color(0xFFF5ECED),
                  fontSize: 13,
                  height: 1.5,
                  fontFamily: 'Georgia',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────── TASKS TAB ───────────────────────────

class TasksTab extends StatefulWidget {
  const TasksTab({super.key});

  @override
  State<TasksTab> createState() => _TasksTabState();
}

class _TasksTabState extends State<TasksTab> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppTheme.bg,
          appBar: AppBar(
            title: const Text('My Tasks'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/add-task'),
                  icon: const Icon(Icons.add_rounded, color: AppTheme.primary),
                  label: const Text('Add', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          body: _appState.tasks.isEmpty
              ? const Center(child: Text('No tasks yet. Add one!', style: TextStyle(color: AppTheme.textSecondary)))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _appState.tasks.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) => _TaskCard(task: _appState.tasks[index]),
                ),
        );
=======
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/add_task_screen.dart';

void main() {
  runApp(const StudentOrganizerApp());
}

class StudentOrganizerApp extends StatelessWidget {
  const StudentOrganizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Student Organizer',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/addTask': (context) => const AddTaskScreen(),
>>>>>>> 0b0df0b60fbc7887448402819477fd433bdb4dbb
      },
    );
  }
}
<<<<<<< HEAD

class _TaskCard extends StatelessWidget {
  final Task task;
  const _TaskCard({required this.task});

  @override
  Widget build(BuildContext context) {
    final daysLeft = task.dueDate.difference(DateTime.now()).inDays;
    final isUrgent = daysLeft <= 2;

    return GestureDetector(
      onTap: () => _appState.toggleTask(task.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: task.isCompleted ? AppTheme.card.withOpacity(0.5) : AppTheme.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: task.isCompleted
                ? AppTheme.deepRed.withOpacity(0.25)
                : AppTheme.primary.withOpacity(0.22),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: task.isCompleted ? AppTheme.primary : Colors.transparent,
                border: Border.all(
                  color: task.isCompleted ? AppTheme.primary : AppTheme.textTertiary,
                  width: 2,
                ),
              ),
              child: task.isCompleted
                  ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      color: task.isCompleted ? AppTheme.textSecondary : AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                      decorationColor: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(task.description, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, size: 12, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        '${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}',
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: task.isCompleted
                              ? AppTheme.deepRed.withOpacity(0.15)
                              : isUrgent
                                  ? AppTheme.primary.withOpacity(0.15)
                                  : AppTheme.primary.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          task.isCompleted
                              ? 'Completed'
                              : (daysLeft == 0 ? 'Due Today' : 'Pending'),
                          style: TextStyle(
                            color: task.isCompleted
                                ? AppTheme.primary
                                : isUrgent
                                    ? AppTheme.primary2
                                    : AppTheme.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────── ADD TASK SCREEN ───────────────────────────

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController  = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(primary: AppTheme.primary, surface: AppTheme.card),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _appState.addTask(Task(
        id:          DateTime.now().millisecondsSinceEpoch.toString(),
        title:       _titleController.text.trim(),
        description: _descController.text.trim(),
        dueDate:     _selectedDate,
      ));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(title: const Text('New Task')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Task Title', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            const SizedBox(height: 8),
            _buildField(controller: _titleController, hint: 'e.g. Math Assignment', validator: (v) => v!.isEmpty ? 'Required' : null),
            const SizedBox(height: 20),
            const Text('Description', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            const SizedBox(height: 8),
            _buildField(controller: _descController, hint: 'Brief description of the task...', maxLines: 3, validator: (v) => v!.isEmpty ? 'Required' : null),
            const SizedBox(height: 20),
            const Text('Due Date', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded, color: AppTheme.primary, size: 18),
                    const SizedBox(width: 12),
                    Text(
                      '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                      style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16),
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_drop_down_rounded, color: AppTheme.textSecondary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('Add Task'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(color: AppTheme.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppTheme.textSecondary),
        filled: true,
        fillColor: AppTheme.card,
        border:             OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        focusedBorder:      OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.primary, width: 1.5)),
        errorBorder:        OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.primary2)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppTheme.primary2)),
      ),
    );
  }
}

// ─────────────────────────── SCHEDULE TAB ───────────────────────────

class ScheduleTab extends StatelessWidget {
  const ScheduleTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(title: const Text("Today's Schedule")),
      body: ListenableBuilder(
        listenable: _appState,
        builder: (context, _) => GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: _appState.schedule.length,
          itemBuilder: (context, index) => _ScheduleCard(item: _appState.schedule[index]),
        ),
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final ScheduleItem item;
  const _ScheduleCard({required this.item});

  void _showDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: AppTheme.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, color: item.color)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(item.subject, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold))),
                ],
              ),
              const SizedBox(height: 20),
              _detailRow(Icons.access_time_rounded, 'Time',      item.time),
              const SizedBox(height: 12),
              _detailRow(Icons.room_rounded,        'Room',      item.room),
              const SizedBox(height: 12),
              _detailRow(Icons.person_rounded,      'Professor', item.professor),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: item.color.withOpacity(0.15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Close', style: TextStyle(color: item.color, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.textSecondary),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
            Text(value, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDetails(context),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: item.color.withOpacity(0.28)),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -15,
              top: -15,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(shape: BoxShape.circle, color: item.color.withOpacity(0.1)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: item.color.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                    child: Icon(Icons.book_rounded, color: item.color, size: 22),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.subject, style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(item.time, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
                      const SizedBox(height: 2),
                      Text(item.room, style: TextStyle(color: item.color, fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} // ← closes _ScheduleCard

// ─────────────────────────── NOTES TAB ───────────────────────────

class NotesTab extends StatelessWidget {
  const NotesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppTheme.bg,
          appBar: AppBar(
            title: const Text('My Notes'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/add-note'),
                  icon: const Icon(Icons.add_rounded, color: AppTheme.primary),
                  label: const Text('Add', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
          body: _appState.notes.isEmpty
              ? const Center(child: Text('No notes yet. Add one!', style: TextStyle(color: AppTheme.textSecondary)))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _appState.notes.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _NoteCard(note: _appState.notes[index]),
                ),
        );
      },
    );
  }
} // ← closes NotesTab

// ─────────────────────────── NOTE CARD ───────────────────────────

class _NoteCard extends StatelessWidget {
  final Note note;
  const _NoteCard({required this.note});

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24)   return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    final color   = AppTheme.noteColors[note.id.hashCode % AppTheme.noteColors.length];
    final timeAgo = _formatTime(note.createdAt);

    return Dismissible(
      key: Key(note.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _appState.deleteNote(note.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppTheme.primary.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_rounded, color: AppTheme.primary),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          border: Border(
            left:   BorderSide(color: color, width: 3),
            top:    BorderSide(color: AppTheme.borderDefault),
            right:  BorderSide(color: AppTheme.borderDefault),
            bottom: BorderSide(color: AppTheme.borderDefault),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: note.content,
                style: const TextStyle(
                  color: Color(0xFFF5ECED),
                  fontSize: 14,
                  height: 1.5,
                  fontFamily: 'Georgia',
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.access_time_rounded, size: 12, color: color.withOpacity(0.7)),
                const SizedBox(width: 4),
                RichText(
                  text: TextSpan(
                    text: timeAgo,
                    style: TextStyle(
                      color: color.withOpacity(0.7),
                      fontSize: 11,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ),
                const Spacer(),
                RichText(
                  text: const TextSpan(
                    text: 'Swipe to delete',
                    style: TextStyle(
                      color: Color(0xFFA08688),
                      fontSize: 10,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} // ← closes _NoteCard

// ─────────────────────────── ADD NOTE SCREEN ───────────────────────────

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _controller = TextEditingController();

  void _submit() {
    if (_controller.text.trim().isEmpty) return;
    _appState.addNote(Note(
      id:        DateTime.now().millisecondsSinceEpoch.toString(),
      content:   _controller.text.trim(),
      createdAt: DateTime.now(),
    ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(title: const Text('New Note')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
                ),
                child: TextField(
                  controller: _controller,
                  maxLines: null,
                  expands: true,
                  autofocus: true,
                  style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, height: 1.6),
                  decoration: const InputDecoration(
                    hintText: 'Write your note here...',
                    hintStyle: TextStyle(color: AppTheme.textSecondary),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('Save Note'),
              ),
            ),
          ],
        ),
      ),
    );
  }
} // ← closes _AddNoteScreenState / AddNoteScreen
=======
>>>>>>> 0b0df0b60fbc7887448402819477fd433bdb4dbb

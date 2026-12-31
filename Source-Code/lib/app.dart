import 'package:material_ui/material_ui.dart';

import 'screens/completed_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/today_screen.dart';
import 'theme/app_theme.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const TodoShell(),
    );
  }
}

class TodoShell extends StatefulWidget {
  const TodoShell({super.key});

  @override
  State<TodoShell> createState() => _TodoShellState();
}

class _TodoShellState extends State<TodoShell> {
  int _selectedIndex = 0;

  static const _screens = <Widget>[
    TodayScreen(),
    TasksScreen(),
    CompletedScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.task_alt_outlined),
            selectedIcon: Icon(Icons.task_alt),
            label: 'Done',
          ),
        ],
      ),
    );
  }
}

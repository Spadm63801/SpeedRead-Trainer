import 'package:material_ui/material_ui.dart';

import '../data/models/passage.dart';
import '../data/models/reading_session.dart';
import '../state/app_state.dart';
import 'analytics/analytics_screen.dart';
import 'dashboard/dashboard_screen.dart';
import 'drills/drills_screen.dart';
import 'library/library_screen.dart';
import 'reader/reader_screen.dart';
import 'settings/settings_sheet.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.appState});

  final AppState appState;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.space_dashboard_outlined),
      selectedIcon: Icon(Icons.space_dashboard),
      label: 'Today',
    ),
    NavigationDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book),
      label: 'Library',
    ),
    NavigationDestination(
      icon: Icon(Icons.center_focus_weak_outlined),
      selectedIcon: Icon(Icons.center_focus_weak),
      label: 'Drills',
    ),
    NavigationDestination(
      icon: Icon(Icons.insights_outlined),
      selectedIcon: Icon(Icons.insights),
      label: 'Progress',
    ),
  ];

  Future<void> _startReading(
    Passage passage, {
    required ReadingMode mode,
    int? targetWpm,
  }) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ReaderScreen(
          appState: widget.appState,
          passage: passage,
          mode: mode,
          targetWpm: targetWpm,
        ),
        fullscreenDialog: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(
        appState: widget.appState,
        onStart: _startReading,
        onNavigate: (index) => setState(() => _selectedIndex = index),
      ),
      LibraryScreen(appState: widget.appState, onStart: _startReading),
      DrillsScreen(appState: widget.appState, onStart: _startReading),
      AnalyticsScreen(appState: widget.appState),
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary
                    .withValues(alpha: .12),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                Icons.auto_stories_rounded,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text('SpeedRead'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => showSettingsSheet(context, widget.appState),
            icon: const Icon(Icons.tune_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        destinations: _destinations,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
      ),
    );
  }
}

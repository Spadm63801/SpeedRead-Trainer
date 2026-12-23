import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/home_shell.dart';
import 'state/app_state.dart';

class SpeedReadTrainerApp extends StatefulWidget {
  const SpeedReadTrainerApp({super.key});

  @override
  State<SpeedReadTrainerApp> createState() => _SpeedReadTrainerAppState();
}

class _SpeedReadTrainerAppState extends State<SpeedReadTrainerApp> {
  late final AppState _appState;
  late final Future<void> _loading;

  @override
  void initState() {
    super.initState();
    _appState = AppState();
    _loading = _appState.load();
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _appState,
      builder: (context, _) => MaterialApp(
        title: 'SpeedRead Trainer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: _appState.settings.themeMode,
        home: FutureBuilder<void>(
          future: _loading,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _StartupError(error: snapshot.error!);
            }
            if (snapshot.connectionState != ConnectionState.done) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return HomeShell(appState: _appState);
          },
        ),
      ),
    );
  }
}

class _StartupError extends StatelessWidget {
  const _StartupError({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40),
              const SizedBox(height: 12),
              Text(
                'Could not load your local training data.',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              SelectableText('$error', textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

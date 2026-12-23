import 'package:material_ui/material_ui.dart';

import '../../data/models/user_settings.dart';
import '../../state/app_state.dart';

Future<void> showSettingsSheet(BuildContext context, AppState appState) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _SettingsSheet(appState: appState),
  );
}

class _SettingsSheet extends StatelessWidget {
  const _SettingsSheet({required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = appState.settings;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
        child: ListView(
          shrinkWrap: true,
          children: [
            Text(
              'Training settings',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Make your practice fit your routine.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 17),
            Text(
              'Appearance',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(
                  value: ThemeMode.system,
                  icon: Icon(Icons.brightness_auto),
                  label: Text('System'),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  icon: Icon(Icons.light_mode_outlined),
                  label: Text('Light'),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  icon: Icon(Icons.dark_mode_outlined),
                  label: Text('Dark'),
                ),
              ],
              selected: {settings.themeMode},
              onSelectionChanged: (value) =>
                  _save(context, settings.copyWith(themeMode: value.first)),
            ),
            const SizedBox(height: 18),
            _SettingSlider(
              title: 'Daily reading goal',
              subtitle: '${settings.dailyGoalMinutes} minutes per day',
              value: settings.dailyGoalMinutes.toDouble(),
              min: 5,
              max: 45,
              divisions: 8,
              onChanged: (value) => _save(
                context,
                settings.copyWith(dailyGoalMinutes: value.round()),
              ),
            ),
            _SettingSlider(
              title: 'Daily session goal',
              subtitle: '${settings.dailyGoalPassages} passages per day',
              value: settings.dailyGoalPassages.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (value) => _save(
                context,
                settings.copyWith(dailyGoalPassages: value.round()),
              ),
            ),
            _SettingSlider(
              title: 'RSVP starting pace',
              subtitle: '${settings.defaultRsvpWpm} words per minute',
              value: settings.defaultRsvpWpm.toDouble(),
              min: 180,
              max: 700,
              divisions: 52,
              onChanged: (value) => _save(
                context,
                settings.copyWith(defaultRsvpWpm: value.round()),
              ),
            ),
            const Divider(height: 25),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.delete_outline,
                color: theme.colorScheme.error,
              ),
              title: const Text('Reset training progress'),
              subtitle: const Text('Delete saved sessions and drill results'),
              onTap: () => _confirmReset(context),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Your data stays on this device.',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save(BuildContext context, UserSettings next) async {
    await appState.updateSettings(next);
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset your progress?'),
        content: const Text(
          'This removes all saved sessions, focus drills, and speed checkpoints from this device. Your settings and offline passages stay available.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset progress'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await appState.resetProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Training progress has been reset.')),
        );
      }
    }
  }
}

class _SettingSlider extends StatelessWidget {
  const _SettingSlider({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
        const SizedBox(height: 5),
      ],
    );
  }
}

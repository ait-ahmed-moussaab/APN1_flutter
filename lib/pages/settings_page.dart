import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Paramètres',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Personnalisez l\'apparence de l\'application',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: Icon(
                  isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: colorScheme.primary,
                ),
                title: const Text('Mode sombre'),
                subtitle: Text(
                  isDarkMode ? 'Thème sombre activé' : 'Thème clair activé',
                ),
                value: isDarkMode,
                onChanged: onThemeChanged,
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(Icons.palette, color: colorScheme.primary),
                title: const Text('Couleur principale'),
                subtitle: const Text('Indigo (Material 3)'),
                trailing: CircleAvatar(
                  radius: 14,
                  backgroundColor: colorScheme.primary,
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(Icons.info_outline, color: colorScheme.primary),
                title: const Text('Version'),
                subtitle: const Text('1.0.0 - TP Flutter N1'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('À propos', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                const Text(
                  'Application développée dans le cadre du TP Flutter. '
                  'Elle démontre l\'installation, la configuration, les thèmes, '
                  'la navigation par drawer et le déploiement web.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

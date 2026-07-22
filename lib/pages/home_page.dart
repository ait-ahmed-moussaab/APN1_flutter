import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.waving_hand, color: colorScheme.primary, size: 32),
                      const SizedBox(width: 12),
                      Text(
                        'Bienvenue !',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Cette application de démonstration présente les concepts '
                    'fondamentaux de Flutter : thèmes, navigation par menu '
                    'latéral, et plusieurs pages fonctionnelles.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Fonctionnalités', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          _FeatureTile(
            icon: Icons.palette,
            title: 'Thèmes',
            subtitle: 'Mode clair et sombre personnalisables',
            color: colorScheme.primary,
          ),
          _FeatureTile(
            icon: Icons.menu,
            title: 'Menu latéral',
            subtitle: 'Navigation entre les différentes pages',
            color: colorScheme.secondary,
          ),
          _FeatureTile(
            icon: Icons.add,
            title: 'Compteur',
            subtitle: 'Gestion d\'état avec setState',
            color: colorScheme.tertiary,
          ),
          _FeatureTile(
            icon: Icons.show_chart,
            title: 'Graphiques',
            subtitle: 'Visualisation de données avec CustomPaint',
            color: Colors.orange,
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
      ),
    );
  }
}

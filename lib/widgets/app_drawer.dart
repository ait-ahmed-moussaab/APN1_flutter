import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  static const _items = [
    _DrawerItem(icon: Icons.home, label: 'Accueil'),
    _DrawerItem(icon: Icons.add_circle_outline, label: 'Compteur'),
    _DrawerItem(icon: Icons.bar_chart, label: 'Graphiques'),
    _DrawerItem(icon: Icons.settings, label: 'Paramètres'),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.secondary],
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: colorScheme.onPrimary,
              child: Icon(Icons.flutter_dash, color: colorScheme.primary, size: 36),
            ),
            accountName: const Text('Demo Flutter'),
            accountEmail: const Text('TP - Navigation & Thèmes'),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                final selected = selectedIndex == index;

                return ListTile(
                  leading: Icon(
                    item.icon,
                    color: selected ? colorScheme.primary : null,
                  ),
                  title: Text(
                    item.label,
                    style: TextStyle(
                      fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                      color: selected ? colorScheme.primary : null,
                    ),
                  ),
                  selected: selected,
                  onTap: () => onItemSelected(index),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Flutter TP - N1',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem {
  const _DrawerItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

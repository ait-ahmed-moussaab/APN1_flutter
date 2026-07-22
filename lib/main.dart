import 'package:flutter/material.dart';
import 'package:APN1_flutter/pages/counter_page.dart';
import 'package:APN1_flutter/pages/graphics_page.dart';
import 'package:APN1_flutter/pages/home_page.dart';
import 'package:APN1_flutter/pages/settings_page.dart';
import 'package:APN1_flutter/theme/app_theme.dart';
import 'package:APN1_flutter/widgets/app_drawer.dart';

void main() {
  runApp(const DemoFlutterApp());
}

class DemoFlutterApp extends StatefulWidget {
  const DemoFlutterApp({super.key});

  @override
  State<DemoFlutterApp> createState() => _DemoFlutterAppState();
}

class _DemoFlutterAppState extends State<DemoFlutterApp> {
  bool _isDarkMode = false;

  void _toggleTheme(bool value) {
    setState(() => _isDarkMode = value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Flutter TP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  static const _titles = ['Accueil', 'Compteur', 'Graphiques', 'Paramètres'];

  void _onItemSelected(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  Widget _buildPage() {
    switch (_selectedIndex) {
      case 0:
        return const HomePage();
      case 1:
        return const CounterPage();
      case 2:
        return const GraphicsPage();
      case 3:
        return SettingsPage(
          isDarkMode: widget.isDarkMode,
          onThemeChanged: widget.onThemeChanged,
        );
      default:
        return const HomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      drawer: AppDrawer(
        selectedIndex: _selectedIndex,
        onItemSelected: _onItemSelected,
      ),
      body: _buildPage(),
    );
  }
}

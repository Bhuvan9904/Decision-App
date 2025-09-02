import 'package:flutter/material.dart';

// Import the screens that will be used in the navigation bar.
import 'home_screen.dart';
import 'result_screen.dart';
import 'info_screen.dart';
import 'settings_screen.dart';

class NavScreen extends StatefulWidget {
  // The constructor is now very simple. It only needs to know
  // which tab to show when it's first created.
  final int initialIndex;

  const NavScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  // This is the only piece of state this widget manages: the currently active tab.
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    // When the widget is first built, set the selected index from the constructor.
    _selectedIndex = widget.initialIndex;
  }

  // The list of pages is now clean and simple. They are declared as final because
  // they don't change. They get all their data from the central provider.
  final List<Widget> _pages = [
    const HomeScreen(key: PageStorageKey('home')),
    const ResultScreen(key: PageStorageKey('result')),
    const InfoScreen(key: PageStorageKey('info')),
    const SettingsScreen(key: PageStorageKey('settings')),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      // IndexedStack is a great widget for tabbed navigation. It keeps all
      // pages in the widget tree, preserving their state (like scroll position)
      // when you switch between them.
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // The BottomNavigationBar handles the UI for switching tabs.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        // The onTap callback is what makes the tabs interactive.
        // It updates the state, causing the widget to rebuild with the new index.
        onTap: (index) => setState(() => _selectedIndex = index),
        
        // --- Style Properties ---
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: isDark ? Colors.grey[500] : Colors.grey[600],
        backgroundColor: theme.scaffoldBackgroundColor,
        type: BottomNavigationBarType.fixed, // Ensures all labels are always visible
        elevation: 10,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
        
        // The list of items to display in the navigation bar.
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Result',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'F² Info',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
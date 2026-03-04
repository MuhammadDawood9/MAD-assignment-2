import 'package:flutter/material.dart';
import 'main.dart'; // To access themeNotifier
import 'screens.dart'; // We will create this next

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  // The four screens required by the assignment
  final List<Widget> _screens = [
    const SearchScreen(),
    const FavoriteScreen(),
    const EmailScreen(),
    const SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. TOP NAVIGATION BAR (APP BAR)
      appBar: AppBar(
        title: const Text('Discover Chicago, II'), // [cite: 12]
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Backward button connected to the previous page [cite: 14, 15]
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        actions: [
          IconButton(
            icon: Icon(themeNotifier.value == ThemeMode.light
                ? Icons.dark_mode
                : Icons.light_mode),
            onPressed: () {
              // Theme button to toggle screen theme
              themeNotifier.value = themeNotifier.value == ThemeMode.light
                  ? ThemeMode.dark
                  : ThemeMode.light;
            },
          )
        ],
      ),

      // THE CURRENT SCREEN BODY
      body: _screens[_currentIndex],

      // 2. BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Needed for 4+ items
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          // Four options required [cite: 20]
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search', // [cite: 21]
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite', // [cite: 22]
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.email),
            label: 'Email', // [cite: 23]
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Setting', // [cite: 24]
          ),
        ],
      ),
    );
  }
}
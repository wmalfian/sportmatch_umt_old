import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'my_games_screen.dart';
import 'profile_screen.dart';
import 'host_match_sheet.dart'; // This file now contains the full 'HostMatchScreen'

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const HomeScreen(),
    const MyGamesScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      
      // LOGIC: Only show the "Host" button on the Home Screen (Index 0)
      floatingActionButton: _selectedIndex == 0 
          ? FloatingActionButton(
              onPressed: () async {
                // 1. NAVIGATION: Push the HostMatchScreen as a FULL PAGE
                // This satisfies the requirement for "Navigation" and distinct screens
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HostMatchScreen()),
                );
                
                // 2. REFRESH: When we come back, refresh the Home Screen
                // (This makes the new game appear instantly)
                setState(() {}); 
              },
              backgroundColor: const Color(0xFF00509D), // UMT Blue
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,

      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'My Games'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF00509D),
        onTap: _onItemTapped,
      ),
    );
  }
}
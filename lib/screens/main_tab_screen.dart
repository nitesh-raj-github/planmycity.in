import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../utils/app_theme.dart';
import 'home_screen.dart';
import 'explore_screen.dart';
import 'list_screens.dart';
import 'profile_screen.dart';

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});
  @override State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  // ignore: unused_field
  int _currentIndex = 0;
  void _rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onCityChanged: _rebuild),
      const ExploreScreen(),
      const MarketplaceScreen(),
      const EventsScreen(),
      ProfileScreen(onLogout: _rebuild),
    ];

    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        activeColor: AppTheme.primaryBlue,
        inactiveColor: AppTheme.textTertiary,
        border: Border(top: BorderSide(color: AppTheme.separator.withValues(alpha: 0.5), width: 0.5)),
        items: const [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.house, size: 24), activeIcon: Icon(CupertinoIcons.house_fill, size: 24), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.map, size: 24), activeIcon: Icon(CupertinoIcons.map_fill, size: 24), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.bag, size: 24), activeIcon: Icon(CupertinoIcons.bag_fill, size: 24), label: 'Market'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.calendar, size: 24), activeIcon: Icon(CupertinoIcons.calendar_today, size: 24), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person, size: 24), activeIcon: Icon(CupertinoIcons.person_fill, size: 24), label: 'Profile'),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) => screens[index],
        );
      },
    );
  }
}

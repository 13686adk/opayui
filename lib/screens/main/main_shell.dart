import 'package:flutter/material.dart';

import '../../widgets/common/custom_bottom_nav.dart';
import '../cards/cards_screen.dart';
import '../finance/finance_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../rewards/rewards_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  late final List<Widget> _screens = const [
    HomeScreen(),
    RewardsScreen(),
    FinanceScreen(),
    CardsScreen(),
    ProfileScreen(),
  ];

  final List<AppBottomNavItem> _items = const [
    AppBottomNavItem(label: 'Home', icon: Icons.home_outlined),
    AppBottomNavItem(label: 'Rewards', icon: Icons.verified_outlined),
    AppBottomNavItem(label: 'Finance', icon: Icons.show_chart_rounded),
    AppBottomNavItem(label: 'Cards', icon: Icons.credit_card_rounded),
    AppBottomNavItem(label: 'Me', icon: Icons.person_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        items: _items,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}

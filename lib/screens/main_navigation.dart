import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import 'home/home_screen.dart';
import 'activity/enhanced_activity_screen.dart';
import 'fields/fields_screen.dart';
import 'journal/journal_screen.dart';

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return Scaffold(
          body: IndexedStack(
            index: appState.currentIndex,
            children: const [
              HomeScreen(),
              EnhancedActivityScreen(),
              FieldsScreen(),
              JournalScreen(),
            ],
          ),
          floatingActionButton: _buildFloatingActionButton(
            appState.currentIndex,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: appState.currentIndex,
            onTap: appState.setCurrentIndex,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppTheme.primaryGreen,
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_outlined),
                activeIcon: Icon(Icons.bar_chart),
                label: 'Finances',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.grass_outlined),
                activeIcon: Icon(Icons.grass),
                label: 'Fields',
              ),
              BottomNavigationBarItem(
                icon: Text('📖', style: TextStyle(fontSize: 24)),
                activeIcon: Text('📖', style: TextStyle(fontSize: 26)),
                label: 'Journal',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget? _buildFloatingActionButton(int currentIndex) {
    // No floating action buttons needed
    return null;
  }
}

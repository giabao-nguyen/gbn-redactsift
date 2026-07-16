import 'package:flutter/material.dart';
import 'package:gbn_redactsift/core/constants/app_constants.dart';
import 'package:gbn_redactsift/features/image_redaction/presentation/image_redaction_screen.dart';
import 'package:gbn_redactsift/features/settings/presentation/settings_screen.dart';
import 'package:gbn_redactsift/features/support/presentation/support_screen.dart';
import 'package:gbn_redactsift/features/text_redaction/presentation/text_redaction_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const double _navigationRailBreakpoint = 840;

  static const List<_AppDestination> _destinations = [
    _AppDestination(
      label: 'Text',
      icon: Icons.text_snippet_outlined,
      selectedIcon: Icons.text_snippet,
      screen: TextRedactionScreen(),
    ),
    _AppDestination(
      label: 'Image',
      icon: Icons.image_outlined,
      selectedIcon: Icons.image,
      screen: ImageRedactionScreen(),
    ),
    _AppDestination(
      label: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      screen: SettingsScreen(),
    ),
    _AppDestination(
      label: 'About',
      icon: Icons.info_outline,
      selectedIcon: Icons.info,
      screen: SupportScreen(),
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useNavigationRail =
            constraints.maxWidth >= _navigationRailBreakpoint;

        return Scaffold(
          appBar: AppBar(
            title: const Text(AppConstants.productName),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: Tooltip(
                  message: AppConstants.localProcessingMessage,
                  child: Icon(Icons.shield_outlined),
                ),
              ),
            ],
          ),
          body: useNavigationRail
              ? _buildWideLayout(constraints.maxWidth)
              : _buildCurrentScreen(),
          bottomNavigationBar: useNavigationRail
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectDestination,
                  destinations: _destinations
                      .map(
                        (destination) => NavigationDestination(
                          icon: Icon(destination.icon),
                          selectedIcon: Icon(destination.selectedIcon),
                          label: destination.label,
                        ),
                      )
                      .toList(),
                ),
        );
      },
    );
  }

  Widget _buildWideLayout(double availableWidth) {
    final useExtendedRail = availableWidth >= 1100;

    return Row(
      children: [
        NavigationRail(
          extended: useExtendedRail,
          labelType: useExtendedRail ? null : NavigationRailLabelType.selected,
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectDestination,
          destinations: _destinations
              .map(
                (destination) => NavigationRailDestination(
                  icon: Icon(destination.icon),
                  selectedIcon: Icon(destination.selectedIcon),
                  label: Text(destination.label),
                ),
              )
              .toList(),
        ),
        const VerticalDivider(width: 1),
        Expanded(child: _buildCurrentScreen()),
      ],
    );
  }

  Widget _buildCurrentScreen() {
    return IndexedStack(
      index: _selectedIndex,
      children: _destinations.map((destination) => destination.screen).toList(),
    );
  }

  void _selectDestination(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}

class _AppDestination {
  const _AppDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.screen,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget screen;
}

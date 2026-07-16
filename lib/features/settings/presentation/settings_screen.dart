import 'package:flutter/material.dart';
import 'package:gbn_redactsift/core/widgets/feature_placeholder.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholder(
      icon: Icons.settings_outlined,
      title: 'Settings',
      description:
          'Language, appearance, privacy, and automatic-clear settings '
          'will be added incrementally.',
    );
  }
}

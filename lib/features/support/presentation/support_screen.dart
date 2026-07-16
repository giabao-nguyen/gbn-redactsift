import 'package:flutter/material.dart';
import 'package:gbn_redactsift/core/constants/app_constants.dart';
import 'package:gbn_redactsift/core/widgets/feature_placeholder.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholder(
      icon: Icons.volunteer_activism_outlined,
      title: AppConstants.productName,
      description:
          '${AppConstants.versionLabel}\n\n'
          'GBN RedactSift is free, contains no advertising, and is being '
          'designed to process user content locally.',
    );
  }
}

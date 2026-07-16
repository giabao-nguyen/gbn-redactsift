import 'package:flutter/material.dart';
import 'package:gbn_redactsift/core/widgets/feature_placeholder.dart';

class ImageRedactionScreen extends StatelessWidget {
  const ImageRedactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholder(
      icon: Icons.image_search_outlined,
      title: 'Image redaction',
      description:
          'Local OCR, selectable detection regions, and manual image '
          'redaction will be implemented in a later milestone.',
    );
  }
}

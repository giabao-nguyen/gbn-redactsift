import 'package:flutter/material.dart';

class TextRedactionScreen extends StatelessWidget {
  const TextRedactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Text redaction', style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Paste text, review detected sensitive information, '
              'and copy a cleaned version before sharing.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            Card(
              color: colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      color: colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Processed locally',
                            style: textTheme.titleMedium?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Content stays on this device during processing.',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const TextField(
              minLines: 8,
              maxLines: 14,
              decoration: InputDecoration(
                labelText: 'Text to review',
                hintText: 'Paste or type text here...',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: null,
                  icon: Icon(Icons.search),
                  label: Text('Scan for sensitive information'),
                ),
                OutlinedButton.icon(
                  onPressed: null,
                  icon: Icon(Icons.delete_outline),
                  label: Text('Clear'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Text detection is not enabled yet. It will be added after '
              'localisation is configured.',
              style: textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

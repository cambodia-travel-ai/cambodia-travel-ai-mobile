import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Temporary preview screen used to visually verify English and Khmer text.
///
/// This page is intentionally self-contained: it only demonstrates the
/// [AppTypography] themes and is not wired into the app navigation.
class AppTypographyDemo extends StatelessWidget {
  const AppTypographyDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AppTypography Preview')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _TypographySection(
              title: 'English · Inter',
              textTheme: AppTypography.english,
              samples: const [
                (style: 'displayLarge', text: 'Discover Cambodia'),
                (style: 'headlineLarge', text: 'Popular Destinations'),
                (style: 'headlineMedium', text: 'Explore Cambodia'),
                (style: 'titleLarge', text: 'Top Attractions'),
                (style: 'titleMedium', text: 'Angkor Wat'),
                (
                  style: 'bodyLarge',
                  text: 'Explore beautiful places in Cambodia.',
                ),
                (style: 'bodyMedium', text: 'Plan your next trip with ease.'),
                (style: 'bodySmall', text: 'Updated 2 minutes ago'),
                (style: 'labelLarge', text: 'VIEW DETAILS'),
              ],
            ),
            const SizedBox(height: 32),
            _TypographySection(
              title: 'Khmer · Noto Sans Khmer',
              textTheme: AppTypography.khmer,
              samples: const [
                (style: 'displayLarge', text: 'ស្វែងយល់ពីប្រទេសកម្ពុជា'),
                (style: 'headlineLarge', text: 'តំបន់ទេសចរណ៍ពេញនិយម'),
                (style: 'headlineMedium', text: 'ស្វែងយល់ពីកម្ពុជា'),
                (style: 'titleLarge', text: 'ទីកន្លែងទាក់ទាញ'),
                (style: 'titleMedium', text: 'ប្រាសាទអង្គរវត្ត'),
                (
                  style: 'bodyLarge',
                  text: 'ស្វែងរកទីតាំងទេសចរណ៍ដ៏ស្រស់ស្អាតនៅកម្ពុជា។',
                ),
                (
                  style: 'bodyMedium',
                  text: 'រៀបចំដំណើរកម្សាន្តរបស់អ្នកយ៉ាងងាយស្រួល។',
                ),
                (style: 'bodySmall', text: 'បានធ្វើបច្ចុប្បន្នភាព ២ នាទីមុន'),
                (style: 'labelLarge', text: 'មើលលម្អិត'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Renders one language section with a labelled sample of every text style.
class _TypographySection extends StatelessWidget {
  const _TypographySection({
    required this.title,
    required this.textTheme,
    required this.samples,
  });

  final String title;
  final TextTheme textTheme;
  final List<({String style, String text})> samples;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.labelLarge?.copyWith(color: AppColors.primary),
        ),
        const Divider(height: 24),
        for (final sample in samples)
          _SampleRow(
            label: sample.style,
            text: sample.text,
            style: _styleFor(sample.style),
          ),
      ],
    );
  }

  TextStyle? _styleFor(String name) {
    switch (name) {
      case 'displayLarge':
        return textTheme.displayLarge;
      case 'headlineLarge':
        return textTheme.headlineLarge;
      case 'headlineMedium':
        return textTheme.headlineMedium;
      case 'titleLarge':
        return textTheme.titleLarge;
      case 'titleMedium':
        return textTheme.titleMedium;
      case 'bodyLarge':
        return textTheme.bodyLarge;
      case 'bodyMedium':
        return textTheme.bodyMedium;
      case 'bodySmall':
        return textTheme.bodySmall;
      case 'labelLarge':
        return textTheme.labelLarge;
      default:
        return textTheme.bodyMedium;
    }
  }
}

/// A single labelled typography sample.
class _SampleRow extends StatelessWidget {
  const _SampleRow({required this.label, required this.text, this.style});

  final String label;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.secondary),
          ),
          const SizedBox(height: 2),
          Text(text, style: style),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';
import 'package:cambodia_travel_ai_mobile/widgets/destination_card.dart';

class DestinationCardDemo extends StatelessWidget {
  const DestinationCardDemo({super.key});

  static const String _angkorImage =
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/'
      'Angkor_Wat_at_sunrise%2C_Siem_Reap%2C_Cambodia.jpg/'
      '1280px-Angkor_Wat_at_sunrise%2C_Siem_Reap%2C_Cambodia.jpg';
  static const String _royalPalaceImage =
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/03/'
      'Royal_Palace_Phnom_Penh%2C_Cambodia.jpg/'
      '1280px-Royal_Palace_Phnom_Penh%2C_Cambodia.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DestinationCard Demo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDestinationCard(
              context,
              name: 'Angkor Wat',
              province: 'Siem Reap',
              imageUrl: _angkorImage,
              description: 'The magnificent temple complex of Angkor Wat, the largest religious monument in the world and a UNESCO World Heritage site.',
              rating: 4.7,
            ),
            const SizedBox(height: AppSpacing.xl),
            _buildDestinationCard(
              context,
              name: 'Royal Palace',
              province: 'Phnom Penh',
              imageUrl: _royalPalaceImage,
              description: 'The Royal Palace of Phnom Penh, the royal residence of the King of Cambodia, featuring stunning architecture and silver pagoda.',
              rating: 4.5,
            ),
            const SizedBox(height: AppSpacing.xl),
            _buildDestinationCard(
              context,
              name: 'Beng Mealea',
              province: 'Siem Reap',
              imageUrl:
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/6/67/'
                  'Beng_Mealea_Temple%2C_Cambodia.jpg/'
                  '1280px-Beng_Mealea_Temple%2C_Cambodia.jpg',
              description: 'A magnificent temple complex hidden in the jungle, similar in style to Angkor Wat but less restored.',
              rating: null,
            ),
            const SizedBox(height: AppSpacing.xl),
            _buildDestinationCard(
              context,
              name: 'Tonle Sap Lake',
              province: 'Pursat',
              imageUrl:
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/'
                  'Tonle_Sap_Lake%2C_Cambodia.jpg/'
                  '1280px-Tonle_Sap_Lake%2C_Cambodia.jpg',
              description: 'The largest freshwater lake in Southeast Asia, known for its floating villages and unique ecosystem.',
              rating: 4.3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDestinationCard(
    BuildContext context, {
    required String name,
    required String province,
    required String imageUrl,
    required String description,
    double? rating,
  }) {
    return DestinationCard(
      name: name,
      province: province,
      imageUrl: imageUrl,
      description: description,
      rating: rating,
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Selected: $name'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
    );
  }
}

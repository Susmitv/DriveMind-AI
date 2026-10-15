
import 'package:flutter/material.dart';
import '../models/airecommend.dart';

class RecommendationDetailsPage extends StatelessWidget {
  final AIRecommendation recommendation;

  const RecommendationDetailsPage({
    super.key,
    required this.recommendation,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recommendation Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 40,
              color: Colors.teal,
            ),

            const SizedBox(height: 16),

            Text(
              recommendation.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: 12),

            Chip(
              label: Text(
                '${recommendation.priority} Priority',
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Why this recommendation?',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            Text(recommendation.explanation),

            const SizedBox(height: 24),

            Text(
              'Supporting Evidence',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            ...recommendation.supportingEvidence.map(
              (evidence) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.fact_check_outlined,
                  color: Colors.teal,
                ),
                title: Text(evidence),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'Recommended Actions',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            ...recommendation.recommendedActions.map(
              (action) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.check_circle_outline,
                  color: Colors.teal,
                ),
                title: Text(action),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Note: This is sample recommendation data, '
              'not a diagnosis generated from actual vehicle '
              'records or an AI model.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

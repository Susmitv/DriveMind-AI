import 'package:flutter/material.dart';
import '../widgets/greetings.dart';
import '../widgets/healthcard.dart';
import '../widgets/diagnosis.dart';
import '../widgets/quickdiagnose.dart';
import '../widgets/recentdianosis.dart';
import '../widgets/recommendation.dart';
import '../models/airecommend.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const AIRecommendation _sampleRecommendation =
    AIRecommendation(
      title: 'Check Your Battery Health',
      explanation:
          'Battery-related problems can sometimes indicate '
          'a charging-system issue. Consider reviewing your '
          'service history and arranging an inspection if '
          'the problem recurs.',
      priority: 'Medium',
      supportingEvidence: [
        'Illustrative battery-related history',
      ],
      recommendedActions: [
        'Review the vehicle service history',
        'Arrange an inspection if the problem recurs',
      ],
    );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal:16,
            vertical: 12,
          ),
          child:Column(
            children:[
              const GreetingHeader(
                username:'Susmit',
                userInitials:'SV',
              ),
              const SizedBox(height:18),

              const VehicleHealthCard(
                vehicleName: 'Tata Nexon EV',
                lastServiceDate: '15 Jun 2025',
                healthScore: 92,
              ),
              //Diagnosis Section
              const SizedBox(height: 22),
              const DiagnosisSection(),
              

              //QUick Diagnostics
              const SizedBox(height: 24),
              const QuickDiagnostics(), 
              //Recent Diagnosis
              const SizedBox(height: 24),
              const RecentDiagnoses(),

              //AI Recommendations
              const SizedBox(height: 24),
              const RecommendationCard(
                recommendation: _sampleRecommendation,
              ),

            ],
          ), 
        ),
      ),
    );
  }
}
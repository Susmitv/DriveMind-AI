import 'package:flutter/material.dart';
import '../widgets/greetings.dart';
import '../widgets/healthcard.dart';
import '../widgets/diagnosis.dart';
import '../widgets/quickdiagnose.dart';
import '../widgets/recentdianosis.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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

            ],
          ), 
        ),
      ),
    );
  }
}
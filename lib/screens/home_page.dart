import 'package:flutter/material.dart';
import '../widgets/greetings.dart';
import '../widgets/healthcard.dart';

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

              const VehicleHealthCard(),

              //Diagnosis Section

              //QUick Diagnostics

              //Recent Diagnosis

              //AI Recommendations

            ],
          ), 
        ),
      ),
    );
  }
}
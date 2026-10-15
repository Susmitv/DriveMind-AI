import 'package:flutter/material.dart';
import '../screens/Dianosisscreen.dart';
import '../models/diagnosisresult.dart';

class DiagnosisSection extends StatefulWidget {
  const DiagnosisSection({super.key});

  @override
  State<DiagnosisSection> createState() => _DiagnosisSectionState();
}

class _DiagnosisSectionState extends State<DiagnosisSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _problemChip(String problem) {
    return ActionChip(
      label: Text(problem),
      onPressed: () {
        setState(() {
          _controller.text = 'My vehicle has a $problem.';
        });
      },
    );
  }

  void _submitDiagnosis() {
    final problem = _controller.text.trim();

    if (problem.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please describe your vehicle problem.'),
        ),
      );
      return;
    }

    final sampleResult = DiagnosisResult(
      title: 'Possible engine-related issue',
      explanation:
          'Further inspection is needed to identify the cause.',
      possibleCauses: [
        'Mechanical component issue',
        'Lubrication-related issue',
      ],
      recommendations: [
        'Check the vehicle manual',
        'Seek a qualified inspection if needed',
      ],
      safetyAdvice:
          'Stop safely if severe knocking or other warning signs occur.',
      severity: 'Medium',
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DiagnosisPage(
          problem: problem,
          result: sampleResult,
        ),
      ),
    );
  }
  

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Heading

        const Text(
          'How can I help with your vehicle today?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 12),

        // Input

        TextField(
          controller: _controller,
          maxLines: 3,
          textInputAction: TextInputAction.done,
          onSubmitted:(_){
            _submitDiagnosis();
          },
          decoration: InputDecoration(
            hintText: 'Describe your vehicle problem...',
            prefixIcon: const Icon(
              Icons.chat_bubble_outline_rounded,
            ),
            suffixIcon: IconButton(
              onPressed: () {
                // Voice input will be added later
              },
              icon: const Icon(
                Icons.mic_none_rounded,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),

        // Action buttons

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  // Camera functionality later
                },
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Capture Vehicle Issue'),
              ),
            ),

            const SizedBox(width: 8),

            OutlinedButton.icon(
              onPressed: () {
                // Gallery/file picker later
              },
              icon: const Icon(Icons.upload_outlined),
              label: const Text('Upload'),
            ),
          ],
        ),

        const SizedBox(height: 10),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _submitDiagnosis,
            icon: const Icon(Icons.send_rounded),
            label: const Text('Diagnose Problem'),
          ),
        ),

        // Suggested problems

        const SizedBox(height: 14),

        const Text(
          'Suggested problems',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _problemChip('Engine Noise'),
            _problemChip('Brake Problem'),
            _problemChip('Battery Issue'),
            _problemChip('Overheating'),
          ],
        ),
      ],
    );
  }
}


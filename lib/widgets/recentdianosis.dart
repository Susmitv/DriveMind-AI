
import 'package:flutter/material.dart';
import '../models/diagnosisrecord.dart';
import '../screens/diagnosisdetailspage.dart';


class RecentDiagnoses extends StatelessWidget {
  const RecentDiagnoses({super.key});

  static const List<DiagnosisRecord> _records = [
    DiagnosisRecord(
      title: 'Brake Pad Wear',
      date: '28 Jul 2025',
      status: 'Resolved',
      confidence: 94,
      description: 'Brake noise reported by the driver.',
    ),
    DiagnosisRecord(
      title: 'Engine Overheating',
      date: '20 Jul 2025',
      status: 'In Progress',
      confidence: 87,
      description: 'The driver reported an overheating concern.',
    ),
    DiagnosisRecord(
      title: 'Low Battery Voltage',
      date: '15 Jul 2025',
      status: 'Pending',
      confidence: 91,
      description: 'The driver reported a possible battery issue.',
    ),
  ];
  IconData _getDiagnosisIcon(String title) {
    if (title.toLowerCase().contains('brake')) {
      return Icons.build_outlined;
    }

    if (title.toLowerCase().contains('engine')) {
      return Icons.thermostat_outlined;
    }

    if (title.toLowerCase().contains('battery')) {
      return Icons.battery_alert_outlined;
    }

    return Icons.car_repair_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Diagnoses',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),

       ..._records.map(
            (record) => _DiagnosisCard(
              record: record,
              title: record.title,
              date: record.date,
              status: record.status,
              confidence: record.confidence,
              icon: _getDiagnosisIcon(record.title),
            ),
          ),
      ],
    );
  }
}


class _DiagnosisCard extends StatelessWidget {
  final String title;
  final String date;
  final String status;
  final int confidence;
  final IconData icon;
  final DiagnosisRecord record;

  const _DiagnosisCard({
    required this.record,
    required this.title,
    required this.date,
    required this.status,
    required this.confidence,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: Colors.teal.withValues(alpha: 0.1),
          child: Icon(
            icon,
            color: Colors.teal,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(date),
              const SizedBox(height: 4),
              Text('Status: $status'),
              const SizedBox(height: 4),
              Text('Confidence: $confidence%'),
            ],
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
        ),
       onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DiagnosisDetailsPage(
              record: record,
            ),
          ),
        );
      },
      ),
    );
  }
}

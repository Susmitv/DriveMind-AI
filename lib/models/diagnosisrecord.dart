
class DiagnosisRecord {
  final String title;
  final String date;
  final String status;
  final int confidence;
  final String description;

  const DiagnosisRecord({
    required this.title,
    required this.date,
    required this.status,
    required this.confidence,
    required this.description,
  });
}

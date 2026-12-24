
class DiagnosisResult {
  final String title;
  final String explanation;
  final List<String> possibleCauses;
  final List<String> recommendations;
  final String safetyAdvice;
  final String severity;

  const DiagnosisResult({
    required this.title,
    required this.explanation,
    required this.possibleCauses,
    required this.recommendations,
    required this.safetyAdvice,
    required this.severity,
  });
}

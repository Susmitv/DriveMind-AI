
class AIRecommendation {
  final String title;
  final String explanation;
  final String priority;
  final List<String> supportingEvidence;
  final List<String> recommendedActions;

  const AIRecommendation({
    required this.title,
    required this.explanation,
    required this.priority,
    required this.supportingEvidence,
    required this.recommendedActions,
  });
}

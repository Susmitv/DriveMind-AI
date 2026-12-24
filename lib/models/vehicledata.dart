
class VehicleKnowledge {
  final String make;
  final String model;
  final int year;
  final String engineType;
  final String fuelType;
  final String overview;

  final List<String> commonIssues;
  final List<String> maintenanceGuidelines;
  final List<String> safetyGuidelines;

  final String knowledgeVersion;
  final DateTime lastUpdated;

  const VehicleKnowledge({
    required this.make,
    required this.model,
    required this.year,
    required this.engineType,
    required this.fuelType,
    required this.overview,
    required this.commonIssues,
    required this.maintenanceGuidelines,
    required this.safetyGuidelines,
    required this.knowledgeVersion,
    required this.lastUpdated,
  });
}

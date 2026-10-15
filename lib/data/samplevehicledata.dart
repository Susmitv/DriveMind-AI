
import '../models/vehicledata.dart';

const sampleVehicleKnowledge = VehicleKnowledge(
  make: 'Tata',
  model: 'Nexon',
  year: 2024,
  engineType: 'Example engine configuration',
  fuelType: 'Petrol',
  overview:
      'Sample vehicle knowledge for testing DriveMind AI.',
  commonIssues: [
    'Example issue: unusual engine temperature',
    'Example issue: difficulty starting the vehicle',
    'Example issue: unusual braking noise',
  ],
  maintenanceGuidelines: [
    'Follow the maintenance schedule in the official owner manual.',
    'Check warning lights and investigate recurring problems.',
    'Use the manufacturer-recommended fluids and components.',
  ],
  safetyGuidelines: [
    'Stop safely if the engine temperature warning indicates overheating.',
    'Do not continue driving if braking performance is compromised.',
    'Consult a qualified technician when a fault may affect vehicle safety.',
  ],
  knowledgeVersion: 'sample-1.0',
  lastUpdated: DateTime.utc(2026, 10, 15),
);

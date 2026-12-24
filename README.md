DriveMind AI

An offline-first vehicle diagnostics assistant, built with Flutter. The goal is to help drivers describe a problem, understand possible causes and get safe next steps, without depending on an internet connection.

Status: in development. The UI is nearly complete and runs on sample data. Local LLMs have been tested separately but are not yet integrated into the app. Diagnoses and recommendations shown in the app are placeholders, not real vehicle advice.

What works today
Dashboard with a vehicle health card, quick actions, recent diagnoses and a recommendation card
Problem input with suggestion chips and empty-input validation
Diagnosis preview showing possible causes, next steps and safety advice
Diagnosis history with a details screen for each record
Recommendation details with supporting evidence and suggested actions
Responsive quick-action grid that switches to one column on narrow screens
Roadmap Ahead
[ ] Integrate a local LLM
[ ] Retrieval-augmented generation (RAG) over vehicle manuals and maintenance records
[ ] Local storage for vehicles and diagnosis history
[ ] Image-based diagnosis
[ ] Vehicle manual viewer, maintenance planner and health insights
Tech stack
Flutter and Dart
Material widgets, StatefulWidget and Navigator
Project structure
lib/
├── data/      # Sample vehicle knowledge
├── models/    # Diagnosis, recommendation and vehicle models
├── screens/   # Home, diagnosis and detail screens
├── widgets/   # Reusable dashboard components
└── main.dart  # App entry point
Getting started

Requires a Flutter SDK that includes Dart 3.11.1 or later.

bash
git clone https://github.com/Susmitv/DriveMind-AI.git
cd DriveMind-AI
flutter pub get
flutter run
Author

Susmit Vaidya (GitHub)

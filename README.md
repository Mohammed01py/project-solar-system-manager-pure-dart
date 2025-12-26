# 🌌 Solar System Manager 🌌

## Overview
Solar System Manager is a Dart-based command-line application that helps you manage and explore celestial bodies in our solar system. It provides an intuitive interface for adding planets, displaying their information with scientific notation, and analyzing them through sorting and filtering capabilities.

## Design Prototype
The application follows object-oriented design principles with an abstract base class `CelestialBody` and specific implementations for planets. It uses generics for type-safe data management and includes robust input validation and JSON persistence.

## Output
Validation, JSON, and Sort examples:

<img width="332" height="897" alt="Image" src="https://github.com/user-attachments/assets/287344dc-1521-47c9-97cc-d00e16e65e23" />


Filter example:

<img width="259" height="476" alt="Image" src="https://github.com/user-attachments/assets/35f5d804-27e6-40ba-b56b-7018e63da60e" />

## Features ✨
- 🪐 Add and manage planets with detailed properties
- 📊 Display mass in scientific notation (x.xxe+yy format)
- 🔍 Sort planets by name, mass, or distance from sun
- 🎯 Filter planets by life support or distance range
- 💾 Persist planet data using JSON serialization
- 📂 Automatic loading of previously saved planet data
- ✅ Robust input validation with error handling
- 🧬 Generic repository for type-safe data management

## Tech Stack 🛠️
- Dart programming language
- Object-oriented programming with inheritance
- Generic programming for flexible data structures
- JSON for data persistence

## Internal Packages Used 📦
- `dart:convert` - For JSON encoding and decoding
- `dart:io` - For file operations and console I/O
- Custom packages:
  - `lib/celestial_body.dart` - Abstract base class for celestial objects
  - `lib/planet.dart` - Implementation for planet objects
  - `lib/generic_repository.dart` - Generic data management
  - `lib/json_managment.dart` - JSON file operations
  - `lib/input_validator.dart` - User input validation
  - `bin/celestial_objects.dart` - Application entry point

## Installation 🚀
1. Make sure you have Dart SDK installed on your system using `dart --version` in your Terminal/CMD. If not installed, follow the instructions at https://dart.dev/get-dart
2. Clone this repository:
```bash
git clone https://github.com/Camp-management/project-solar-system-manager-Mohammed01py.git
```
3. Navigate to the project directory:
```bash
cd solar-system-manager
```
4. Get dependencies:
```bash
dart pub get
```
5. Run the application:
```bash
dart run
```

## Folder Structure 📂
```
solar_system_manager/
├── bin/
│   └── celestial_objects.dart        # Application entry point
├── lib/               
│   ├── celestial_body.dart           # Abstract base class
│   ├── planet.dart                   # Planet implementation
│   ├── generic_repository.dart       # Generic data repository
│   ├── json_managment.dart           # JSON file operations
│   └── input_validator.dart          # Input validation utilities
├── pubspec.yaml                      # Project dependencies
├── planets.json                      # Auto-generated data file
└── README.md                         # This file
```

## How It Works 🔍
The Solar System Manager uses an object-oriented approach with inheritance. The `CelestialBody` serves as an abstract base class, with the `Planet` class extending it. The application features:

- **Generic Repository**: Type-safe storage and management of planets
- **Scientific Notation**: Automatic formatting of large mass values (e.g., 5.97e+24)
- **Data Persistence**: Automatic saving/loading of planet data in JSON format
- **Input Validation**: Comprehensive validation for all user inputs
- **Interactive Menu**: Easy-to-use interface for all operations

Data is stored in memory during runtime and automatically persisted to `planets.json` for later retrieval. The application supports sorting by various criteria and filtering based on user-defined conditions.

## Usage Examples 💫
```
How many planets would you like to add? 2

Enter details for Planet 1:
Name: Earth
Mass (kg): 5.97e24
Distance from sun (million km): 149.6
Supports life? (yes/no): yes
Planet "Earth" added successfully!

Enter details for Planet 2:
Name: Mars
Mass (kg): 6.42e23
Distance from sun (million km): 227.9
Supports life? (yes/no): no
Planet "Mars" added successfully!
```

## Contributing 🤝
Contributions, issues, and feature requests are welcome! Feel free to check the issues page or submit a pull request.

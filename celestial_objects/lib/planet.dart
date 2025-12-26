import 'package:celestial_objects/celestial_body.dart';

class Planet extends CelestialBody {
  final double distanceFromTheSun;
  final bool supportsLife;

  Planet({required super.name, required super.mass, required this.distanceFromTheSun, required this.supportsLife,});

  // Validation as req
  Planet.withValidation({required String name, required double mass, required this.distanceFromTheSun, required this.supportsLife}) : super(name: name, mass: mass){
    if (name.isEmpty) {
      throw ArgumentError("Planet's name is empty");
    }
    if (mass <= 0){
      throw ArgumentError("Planet's mass is 0 or less, it needs to be 1 or higher then 1");
    }
    if (distanceFromTheSun < 0) {
      throw ArgumentError("distance from the sun can't be less than 0");
    }
  }

  // Convert from .json
  factory Planet.fromJSON(Map<String, dynamic> json) {
    try {
      return Planet(
        name: json['name'] as String,
        mass: (json['mass'] as num).toDouble(),
        distanceFromTheSun: (json['distanceFromTheSun'] as num).toDouble(),
        supportsLife: json['supportsLife'] as bool,
      );
    } catch (e) {
      throw FormatException("Wrong JSON type in $e");
    }
  }

  // Convert to .json
  Map<String, dynamic> toJSON(){
    return {
      "name" : name,
      "mass" : mass,
      "distanceFromTheSun" : distanceFromTheSun,
      "supportsLife" : supportsLife,
    };
  }

  @override
  void displayInfo(){
    super.displayInfo(); // Call the older displayinfo first
    print("Distance from sun: $distanceFromTheSun million km\nHas Life: ${supportsLife ? "yes": "No"}");
  }
} 
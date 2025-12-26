import 'dart:io';

import 'package:celestial_objects/display_planets.dart';
import 'package:celestial_objects/generic_repository.dart';
import 'package:celestial_objects/json_managment.dart';
import 'package:celestial_objects/planet.dart';
import 'package:celestial_objects/input_validator.dart';


void main() async{
  // Create repository for planets
  final planetRepo= GenericRepository<Planet>();

  // Load planets json
  final jsonManagment = JsonManagment("planets.json");
  final loadPlanets = await jsonManagment.loadPlanets();
  for (var planet in loadPlanets){
    planetRepo.add(planet);
  }
  if (loadPlanets.isNotEmpty){
    stdout.write("loaded ${loadPlanets.length}\n");
  }

  // How many planets to add
  final numPlanets= InputValidator.getPosInt("How many planets you wanna add?: ",);

  for (int i=0; i<numPlanets;i++){
    print("Enter plant info for plant number: ${i+1}");

    try{
      final name = InputValidator.getNonEmptyString("Name: ");
      final mass = InputValidator.getPosDouble("Mass: ");
      final distance= InputValidator.getNonNegDouble("Distance from sun: ",);
      final supportsLife = InputValidator.getBoolean("Has Life: ",);

      final planet = Planet.withValidation(name: name, mass: mass, distanceFromTheSun: distance, supportsLife: supportsLife);
      planetRepo.add(planet);
      print("\nPlanet $name have been added");
    } catch (e) {
      print("Error: $e \nWe will contine to other planet");
    }
  }

  // Updating the planet list 
  jsonManagment.savePlanets(planetRepo.getAll());
  print("Planet data have been saved");

  // Here where we have a menu where you pic 
  bool running= true;
  while(running){
    stdout.write("\nWhat you wanna do?\n");
    stdout.write("1- Display all planets\n");
    stdout.write("2- Sort planets\n");
    stdout.write("3- Filter planets\n");
    stdout.write("4- Exit\n");
    final choice = InputValidator.getIntInRange("Enter your choice 1, 2, 3 or 4: ", 1, 4);
    switch (choice) {
      case 1:
      displayPlanets(planetRepo.getAll());
      break;
      case 2:
      sorter(planetRepo);
      break;
      case 3:
      filterer(planetRepo);
      break;
      case 4:
      running= false;
      break;
    }
  }
}

// Sorting Menu
void sorter(GenericRepository<Planet> repository){
  print("\nSort by: \n1- Name\n2- Mass\n3- Distance from Sun");
  final sortChoice = InputValidator.getIntInRange("Enter your choice 1, 2, or 3: ", 1, 3);

  List<Planet> sortedPlanets;

  switch(sortChoice){
    case 1:
    sortedPlanets = repository.sort((a, b) => a.name.compareTo(b.name));
    print("Sorted by name");
    break;
    case 2:
    sortedPlanets = repository.sort((a, b) => a.mass.compareTo(b.mass));
    print("Sorted by mass");
    break;
    case 3:
    sortedPlanets = repository.sort((a, b) => a.distanceFromTheSun.compareTo(b.distanceFromTheSun));
    print("Sorted by distance from the sun");
    break;
    default:
    return;
  }
  displayPlanets(sortedPlanets);
}

// Filtering Menu
void filterer(GenericRepository<Planet> repository){
  print("\nFilter by: ");
  print("1- Plants that has life: ");
  print("2- plants that between 2 ranges");

  final filterChoice = InputValidator.getIntInRange("Enter your choice 1 or 2: ", 1, 2);
  List<Planet> filterer;

  switch(filterChoice){
    case 1:
    filterer = repository.filter((singleplanet) => singleplanet.supportsLife);
    print("\n Planets that has lifes");
    break;
    case 2:
    final minDistance= InputValidator.getNonNegDouble("Enter min distance(million km): ",);
    final maxDistance= InputValidator.getNonNegDouble("Enter max distance(million km): ",);
    if(minDistance>maxDistance){
      print("Wrong input, min must have the lower value than the max number");
      return;
    }
    filterer = repository.filter((singleplanet)=> singleplanet.distanceFromTheSun>=minDistance && singleplanet.distanceFromTheSun<=maxDistance,);
    print("\n Planets within $minDistance-$maxDistance: ");
    break;
    default:
    return;
  }
  displayPlanets(filterer);
}

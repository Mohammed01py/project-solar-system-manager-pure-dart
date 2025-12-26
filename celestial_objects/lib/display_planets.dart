import 'package:celestial_objects/planet.dart';

void displayPlanets(List<Planet>planet){
  if (planet.isEmpty){
    print("\nThere's no planets to show");
    return;
  }
  print("\nHow many planets that exists: ");
  print("==============================");
  for (var singleplanet in planet){
    singleplanet.displayInfo();
    print("-------------------------------");
  }
}
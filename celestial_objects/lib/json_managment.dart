import 'package:celestial_objects/planet.dart';
import 'dart:convert';
import 'dart:io';

class JsonManagment {
  final String filename;
  JsonManagment(this.filename);

  // Load from json
  Future<List<Planet>> loadPlanets() async {
    try{
      final file = File(filename);
      if(!await file.exists()) {
        return[];
      }
      final jsonString = await file.readAsString();
      final jsonList   = json.decode(jsonString) as List;

      return jsonList.map((json) => Planet.fromJSON(json as Map<String, dynamic>)).toList();
    } catch (e) {
      stdout.write("Can't load from file: $e");
      return [];
    }
  }


  // Save to josn
  Future<void> savePlanets(List<Planet> planet) async {
    try {
      final file = File(filename);
      final jsonList = planet.map((planet) => planet.toJSON()).toList();
      final jsonString = const JsonEncoder.withIndent("").convert(jsonList);

      await file.writeAsString(jsonString);
    } catch (e) {
      stdout.write("Can't save to file: $e");
    }
  }
}
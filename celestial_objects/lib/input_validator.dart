import 'dart:io';

class InputValidator {
  // so it can't be empty
  static String getNonEmptyString(String prompt){
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim() ?? "";

      if (input.isNotEmpty){
        return input;
      }
      print("input's empty");
    }
  }

  // It's a positive integer number
  static int getPosInt(String prompt){
    while(true){
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim()??"";
      try{
        final value = int.parse(input);
        if (value>0){
          return value;
        }
        print("Enter Positive Number");
      } catch (e) {
        print("Wrong input, please enter normal integer number");
      }
    }
  }

  // To get int with specific range
  static int getIntInRange(String prompt, int min, int max) {
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim()??"";
      try{
        final value = int.parse(input);
        if (value>= min&& value <=max){
          return value;
        }
        print("Enter a number between $min and $max");
      } catch (e) {
        print("Wrong input, enter an integer");
      }
    }
  }

  // Getting the positive double number from user
  static double getPosDouble(String prompt){
    while(true){
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim()??"";
      try{
        final value = double.parse(input);
        if(value>0){
          return value;
        }
        print("Enter positive number");
      } catch (e) {
        print("Wrong number. Enter a double number");
      }
    }
  }
  // make sure it's positive double number
  static double getNonNegDouble(String prompt){
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim()??"";
      try{
        final value = double.parse(input);
        if (value>=0){
          return value;
        }
        print("Enter postive number");
      } catch (e) {
        print("Wrong input, enter a postive number");
      }
    }
  }
  // y=yes n=no validation
  static bool getBoolean(String prompt) {
    while(true){
      stdout.write(prompt);
      final input= stdin.readLineSync()?.trim().toLowerCase()??"";
      if (input =="yes" || input=="y"){
        return true;
      } else if (input =="no" || input=="n"){
        return false;
      }
      print("Enter either Yes or No");
    }
  }
}
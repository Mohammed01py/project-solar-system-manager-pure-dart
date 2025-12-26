abstract class CelestialBody{
  final String name;
  final double mass;

  // Normal Const as req
  CelestialBody({required this.name, required this.mass});

  // Named Const
  CelestialBody.unkown(): name="unkown",mass=0;

  void displayInfo(){
    print("Name: $name");
    print("Mass: ${_massFormat(mass)} kg");
  }

  String _massFormat(double value){
    if (value == 0) return '0.00e+00';
    
    String scientificString = value.toStringAsExponential(2);
    
    // Making the format like x.xxe+yy
    if (scientificString.contains('e')) {
      List<String> parts = scientificString.split('e');
      String mantissa = parts[0];
      int exponent = int.parse(parts[1]);
      
      // Format the "exponent" with sign and two digits
      String exponentStr;
      if (exponent >= 0) {
        exponentStr = '+${exponent.toString().padLeft(2, '0')}';
      } else {
        exponentStr = '-${exponent.abs().toString().padLeft(2, '0')}';
      }
      
      return '${mantissa}e$exponentStr';
    }
    
    return scientificString;
  }
}
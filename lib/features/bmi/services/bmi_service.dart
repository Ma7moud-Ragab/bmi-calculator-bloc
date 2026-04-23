class BmiService {
  double calculateBmi({
    required double height, // cm
    required int weight, // kg
  }) {
    final heightInMeter = height / 100;

    return weight / (heightInMeter * heightInMeter);
  }

  String getBmiCategory(double bmi) {
    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi < 25) {
      return "Normal";
    } else if (bmi < 30) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:bmi_calculator/features/bmi/services/bmi_service.dart';

void main() {
  late BmiService bmiService;

  setUp(() {
    bmiService = BmiService();
  });

  group("BMI Calculation Tests", () {
    test("should calculate BMI correctly", () {
      /// Arrange
      double height = 175;
      int weight = 70;

      /// Act
      final result = bmiService.calculateBmi(height: height, weight: weight);

      /// Assert
      expect(result, closeTo(22.86, 0.1));
    });

    test("should return Underweight", () {
      /// Arrange
      double bmi = 17.0;

      /// Act
      final result = bmiService.getBmiCategory(bmi);

      /// Assert
      expect(result, "Underweight");
    });

    test("should return Normal", () {
      /// Arrange
      double bmi = 22.0;

      /// Act
      final result = bmiService.getBmiCategory(bmi);

      /// Assert
      expect(result, "Normal");
    });

    test("should return Overweight", () {
      /// Arrange
      double bmi = 27.0;

      /// Act
      final result = bmiService.getBmiCategory(bmi);

      /// Assert
      expect(result, "Overweight");
    });

    test("should return Obese", () {
      /// Arrange
      double bmi = 32.0;

      /// Act
      final result = bmiService.getBmiCategory(bmi);

      /// Assert
      expect(result, "Obese");
    });
  });
}

import 'package:equatable/equatable.dart';

class BmiState extends Equatable {
  final int age;
  final int weight;
  final double height;
  final bool isMale;
  final double? bmi;

  const BmiState({
    required this.age,
    required this.weight,
    required this.height,
    required this.isMale,
    this.bmi,
  });

  BmiState copyWith({
    int? age,
    int? weight,
    double? height,
    bool? isMale,
    double? bmi,
  }) {
    return BmiState(
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      isMale: isMale ?? this.isMale,
      bmi: bmi ?? this.bmi,
    );
  }

  @override
  List<Object?> get props => [age, weight, height, isMale, bmi];
}

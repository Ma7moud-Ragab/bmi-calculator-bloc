import 'package:equatable/equatable.dart';

abstract class BmiEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class IncreaseAge extends BmiEvent {}

class DecreaseAge extends BmiEvent {}

class IncreaseWeight extends BmiEvent {}

class DecreaseWeight extends BmiEvent {}

class ChangeHeight extends BmiEvent {
  final double height;

  ChangeHeight(this.height);

  @override
  List<Object?> get props => [height];
}

class ChangeGender extends BmiEvent {
  final bool isMale;

  ChangeGender(this.isMale);

  @override
  List<Object?> get props => [isMale];
}

class CalculateBmi extends BmiEvent {}

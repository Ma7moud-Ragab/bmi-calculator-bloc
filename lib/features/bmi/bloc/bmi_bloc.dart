import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/bmi_service.dart';
import 'bmi_event.dart';
import 'bmi_state.dart';

class BmiBloc extends Bloc<BmiEvent, BmiState> {
  final BmiService bmiService = BmiService();
  BmiBloc()
    : super(const BmiState(age: 30, weight: 78, height: 175, isMale: true)) {
    on<IncreaseAge>((event, emit) {
      emit(state.copyWith(age: state.age + 1));
    });

    on<DecreaseAge>((event, emit) {
      emit(state.copyWith(age: state.age - 1));
    });

    on<IncreaseWeight>((event, emit) {
      emit(state.copyWith(weight: state.weight + 1));
    });

    on<DecreaseWeight>((event, emit) {
      emit(state.copyWith(weight: state.weight - 1));
    });

    on<ChangeHeight>((event, emit) {
      emit(state.copyWith(height: event.height));
    });

    on<ChangeGender>((event, emit) {
      emit(state.copyWith(isMale: event.isMale));
    });

    on<CalculateBmi>((event, emit) {
      final result = bmiService.calculateBmi(
        height: state.height,
        weight: state.weight,
      );

      emit(state.copyWith(bmi: result));
    });
  }
}

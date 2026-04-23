import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../bloc/bmi_bloc.dart';
import '../bloc/bmi_event.dart';
import '../bloc/bmi_state.dart';
import '../services/bmi_service.dart';
import 'bmi_result_screen.dart';

class BmiInputScreen extends StatelessWidget {
  const BmiInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFF6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<BmiBloc, BmiState>(
            builder: (context, state) {
              return Column(
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "BMI CALCULATOR",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  /// Age + Weight
                  Row(
                    children: [
                      Expanded(
                        child: buildBox(
                          "Age",
                          state.age,
                          () => context.read<BmiBloc>().add(IncreaseAge()),
                          () => context.read<BmiBloc>().add(DecreaseAge()),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child:  buildBox(
                          "Weight (KG)",
                          state.weight,
                          () => context.read<BmiBloc>().add(IncreaseWeight()),
                          () => context.read<BmiBloc>().add(DecreaseWeight()),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// Height
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: _boxDecoration(),
                    child: Column(
                      children: [
                        const Text("Height (CM)"),
                        const SizedBox(height: 10),
                        Text(
                          "${state.height.toInt()}",
                          style: const TextStyle(fontSize: 28),
                        ),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: AppColors.primary,
                            inactiveTrackColor: Colors.grey.shade300,
                            thumbColor: AppColors.primary,
                            overlayColor: AppColors.primary.withOpacity(0.2),
                            trackHeight: 4,
                          ),
                          child: Slider(
                            value: state.height,
                            min: 50,
                            max: 300,
                            onChanged: (value) {
                              context.read<BmiBloc>().add(ChangeHeight(value));
                            },
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Gender
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              context.read<BmiBloc>().add(ChangeGender(true));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: state.isMale
                                    ? AppColors.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  "Male",
                                  style: TextStyle(
                                    color: state.isMale
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              context.read<BmiBloc>().add(ChangeGender(false));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: !state.isMale
                                    ? AppColors.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  "Female",
                                  style: TextStyle(
                                    color: !state.isMale
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),

                  /// Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final bloc = context.read<BmiBloc>();

                        bloc.add(CalculateBmi());

                        final bmi = bloc.state.bmi ?? 0;

                        final category = BmiService().getBmiCategory(bmi);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                BmiResultScreen(bmi: bmi, category: category),
                          ),
                        );
                      },
                      child: const Text("Calculate BMI"),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

 Widget buildBox(
    String title,
    int value,
    VoidCallback onAdd,
    VoidCallback onRemove,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Column(
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text(
            "$value",
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6C63FF),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              circleButton(Icons.remove, onRemove),
              const SizedBox(width: 10),
              circleButton(Icons.add, onAdd),
            ],
          ),
        ],
      ),
    );
  }
  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }
  Widget circleButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF1C1C3A),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
  Widget buildMainButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF9C97FF)],
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
   BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    );
  }
}

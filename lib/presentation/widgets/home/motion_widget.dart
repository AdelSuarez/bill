import 'package:animate_do/animate_do.dart';
import 'package:bill/config/theme/constants.dart';
import 'package:bill/presentation/blocs/form_motion/form_motion_cubit.dart';
import 'package:bill/presentation/blocs/motion/motion_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Motion extends StatelessWidget {
  final TypeMotion typeMotion;
  final String title;
  final String description;
  final IconData icon;
  const Motion({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.typeMotion,
  });

  @override
  Widget build(BuildContext context) {
    final motionCubit = context.watch<MotionCubit>();
    final formMotionCubit = context.watch<FormMotionCubit>();
    final isSelected = motionCubit.state.motion == typeMotion;

    return GestureDetector(
      onTap: () {
        motionCubit.toggleMotion(typeMotion);
        formMotionCubit.motionChanged(typeMotion);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: FadeIn(
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(15),
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? AppColor.primary.value : Colors.transparent,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: AppColor.primary.value,
                  ),
                  child: Icon(icon, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(description),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

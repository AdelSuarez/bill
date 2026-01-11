part of 'motion_cubit.dart';

enum TypeMotion { none, income, egress }

class MotionState extends Equatable {
  final TypeMotion motion;
  const MotionState({required this.motion});

  @override
  List<Object> get props => [motion];
}

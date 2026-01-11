import 'package:bill/config/theme/constants.dart';
import 'package:bill/presentation/blocs/form_motion/form_motion_cubit.dart';
import 'package:bill/presentation/blocs/motion/motion_cubit.dart';
import 'package:bill/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovementSelectionWidget extends StatefulWidget {
  const MovementSelectionWidget({super.key});

  @override
  State<MovementSelectionWidget> createState() =>
      _MovementSelectionWidgetState();
}

class _MovementSelectionWidgetState extends State<MovementSelectionWidget> {
  // 0 = Selección, 1 = Inputs
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    // Obtenemos el estado actual para saber qué título mostrar
    final motionCubit = context.watch<MotionCubit>();
    final isIncome = motionCubit.state.motion == TypeMotion.income;
    final formMotionCubit = context.watch<FormMotionCubit>();

    return Container(
      width: double.infinity,
      // Si usas isScrollControlled: true en el showModal, esto se estira.
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        color: AppColor.background.value,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Se adapta al contenido
        children: [
          const SizedBox(height: 10),
          Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    // Si estamos en el paso 1 (inputs), volvemos atrás.
                    // Si estamos en el paso 0 (selección), cerramos el modal.
                    if (_currentStep == 1) {
                      setState(() {
                        _currentStep = 0;
                      });
                      formMotionCubit.resetForm();
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(
                    _currentStep == 1 ? Icons.arrow_back : Icons.close,
                  ),
                ),
              ),
              Text(
                _currentStep == 0
                    ? "Nuevo movimiento"
                    : (isIncome ? "Nuevo Ingreso" : "Nuevo Egreso"),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Flexible(
            // Flexible permite que el contenido sea scrolleable si es necesario
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (Widget child, Animation<double> animation) {
                // Animación de deslizamiento lateral
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                );
              },
              // Aquí decidimos qué mostrar según el paso
              child: _currentStep == 0
                  ? _SelectionStep(key: const ValueKey(0))
                  : _InputFormStep(key: const ValueKey(1)),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: CustomButton(
              // Cambiamos el texto del botón
              text: _currentStep == 0 ? "Continuar" : "Guardar",
              onPressed: motionCubit.state.motion != TypeMotion.none
                  ? () {
                      if (_currentStep == 0) {
                        // Si estamos en selección, pasamos a los inputs
                        setState(() {
                          _currentStep = 1;
                        });
                      } else {
                        formMotionCubit.submit();
                      }
                    }
                  : null,
            ),
          ),
          // Margen extra para teclados o safe area si es necesario
          SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
        ],
      ),
    );
  }
}

class _SelectionStep extends StatelessWidget {
  const _SelectionStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Align(
            alignment: AlignmentGeometry.topLeft,
            child: Text('Seleccione el tipo de movimiento que desea realizar.'),
          ),
        ),
        const SizedBox(height: 20),
        const Motion(
          title: 'Ingreso',
          description: 'Dinero entrante',
          icon: Icons.trending_up_rounded,
          typeMotion: TypeMotion.income,
        ),
        const Motion(
          title: 'Egreso',
          description: 'Dinero saliente',
          icon: Icons.trending_down_rounded,
          typeMotion: TypeMotion.egress,
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _InputFormStep extends StatelessWidget {
  const _InputFormStep({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos SingleChildScrollView por si salen el teclado
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: BlocBuilder<FormMotionCubit, FormMotionState>(
          builder: (context, state) {
            final formMotionCubit = context.read<FormMotionCubit>();
            return Form(
              child: Column(
                children: [
                  SizedBox(height: 20),

                  CustomTextFormField(
                    initialValue: state.text.value,
                    onChanged: formMotionCubit.textChanged,
                    label: "Titulo",
                    errorMessage: state.text.errorMessage,
                  ),
                  SizedBox(height: 15),
                  CustomTextFormField(
                    initialValue: state.amount.value,
                    onChanged: formMotionCubit.amountChanged,
                    label: "Monto",
                    keyboardType: TextInputType.numberWithOptions(),
                    errorMessage: state.amount.errorMessage,
                  ),
                  SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2050),
                            helpText: 'Seleccione la fecha',
                            cancelText: 'Cancelar',
                            confirmText: 'Aceptar',
                          );

                          if (picked != null) {
                            final dateString =
                                "${picked.day}/${picked.month}/${picked.year}";
                            formMotionCubit.dateChanged(dateString);
                          }
                        },
                        child: Icon(Icons.calendar_today),
                      ),

                      Text(
                        state.date.errorMessage == null
                            ? state.date.value.isNotEmpty
                                  ? state.date.value
                                  : 'Seleccione una fecha'
                            : state.date.errorMessage!,
                        style: TextStyle(
                          fontSize: 16,
                          color: state.date.errorMessage == null
                              ? null
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

import 'package:bill/presentation/blocs/motion/motion_cubit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _Header(name: 'Alex'),
          SizedBox(height: 20),
          _StatusData(),
        ],
      ),
    );
  }
}

class _StatusData extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Color(0xFF2E2E2C),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              "20 agosto 2026",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            SizedBox(height: 20),
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _Data(data: '0', title: 'Ingreso', motion: TypeMotion.income),
                  VerticalDivider(color: Colors.grey, thickness: 1, width: 20),
                  _Data(data: '0', title: 'Egreso', motion: TypeMotion.egress),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Data extends StatelessWidget {
  final String title;
  final String data;
  final TypeMotion motion;
  const _Data({required this.title, required this.data, required this.motion});

  @override
  Widget build(BuildContext context) {
    final typeMotion = motion == TypeMotion.income;

    return Column(
      children: [
        Row(
          children: [
            Text(title, style: TextStyle(color: Colors.white, fontSize: 20)),
            Icon(
              typeMotion
                  ? Icons.arrow_upward_rounded
                  : Icons.arrow_downward_rounded,
              color: typeMotion ? Colors.green : Colors.red,
            ),
          ],
        ),
        Text(
          "$data\$",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final String name;

  const _Header({required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bienvenido de nuevo!",
                style: TextStyle(fontSize: 25, color: Colors.grey.shade700),
              ),
              Text(
                name,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => context.push('/setting'),
          icon: Icon(Icons.settings),
        ),
      ],
    );
  }
}

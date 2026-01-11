import 'package:flutter/material.dart';

class SettingScreens extends StatelessWidget {
  static const name = "setting-scree";
  const SettingScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Configuracion')));
  }
}

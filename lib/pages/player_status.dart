import 'package:flutter/material.dart';
import 'package:vampire_controller/components/custom_app_bar.dart';
import 'package:vampire_controller/utils/image_path_utils.dart';

import '../components/horizontalPoints.dart';
import '../components/vertical_points.dart';
import '../components/vertical_points_list.dart';

class PlayerStatus extends StatefulWidget {
  const PlayerStatus({super.key});

  @override
  State<PlayerStatus> createState() => _PlayerStatusState();
}

class _PlayerStatusState extends State<PlayerStatus> {
  int blood = 0;
  int vitality = 0;

  int bloodMax = 10;
  int vitalityExtra = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar.create(),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Horizontalpoints(
                title: 'Força de vontade',
                empty: PONTO_PERMANENTE_BRANCO,
                filled: PONTO_PERMANENTE_PREENCHIDO,
              ),
              Horizontalpoints(
                title: 'Sangue',
                empty: 'lib/assets/ponto_volatil_branco.png',
                filled: 'lib/assets/ponto_volatil_cheio.png',
              ),
              VerticalPointsList(),
            ],
          ),
        ),
      ),
    );
  }
}

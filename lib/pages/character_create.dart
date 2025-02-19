import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vampire_controller/components/add_attibute_column.dart';
import 'package:vampire_controller/components/character_description.dart';
import 'package:vampire_controller/components/custom_app_bar.dart';
import 'package:vampire_controller/model/attribute.dart';
import 'package:vampire_controller/model/character.dart';
import 'package:vampire_controller/repository/shared_preferency_repository.dart';

class CharacterCreatePage extends StatefulWidget {
  Character? character;
  CharacterCreatePage({super.key, this.character});

  @override
  State<CharacterCreatePage> createState() => _CharacterCreatePageState();
}

class _CharacterCreatePageState extends State<CharacterCreatePage> {
  var characterVoid = Character(
    id: Random().nextDouble().toString(),
    nome: '',
    jogador: '',
    cronica: '',
    natureza: '',
    comportamento: '',
    conceito: '',
    cla: '',
    geracao: '',
    senhor: '',
    talentos: [],
    pericias: [],
    conhecimentos: [],
    disciplinas: [],
    antecedentes: [],
    virtudes: [],
    qualidades: [],
    defeitos: [],
    rituais: [],
    humanidade: Attribute('Humanidade', 0),
    forcaVontade: Attribute('Força de Vontade', 0),
    pontosSangue: Attribute('Pontos de Sangue', 0),
  );

  @override
  Widget build(BuildContext context) {
    var character = widget.character ?? characterVoid;

    var appBar = CustomAppBar.create();
    appBar.actions!.add(
      IconButton(
        onPressed: () {
          SharedPreferencyRepository.getString(Character.CHARACTERES).then(
            (characteresListString) {
              List<dynamic> characteresListDynamic = jsonDecode(
                  characteresListString.isEmpty ? '[]' : characteresListString);

              var list = characteresListDynamic
                  .map((e) => jsonDecode(jsonEncode(e)))
                  .toList();

              var indexWhere = list.indexWhere((c) => c['id'] == character.id);
              if (indexWhere == -1) {
                list.add(character);
              } else {
                list[indexWhere] = character;
              }

              SharedPreferencyRepository.saveString(
                  Character.CHARACTERES, jsonEncode(list));
              Navigator.of(context).pop(list);
            },
          );
        },
        icon: Icon(Icons.save),
      ),
    );
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: appBar,
        body: SingleChildScrollView(
          child: Column(
            children: [
              CharacterDescription(
                character: character,
              ),
              AddAttibuteColumn(
                variable: false,
                max: 10,
                attributes: character.fisicos,
                title: 'Fisicos',
              ),
              AddAttibuteColumn(
                variable: false,
                max: 10,
                attributes: character.sociais,
                title: 'Sociais',
              ),
              AddAttibuteColumn(
                variable: false,
                max: 10,
                attributes: character.mentais,
                title: 'Mentais',
              ),
              AddAttibuteColumn(
                variable: false,
                max: 10,
                attributes: character.talentos,
                title: 'Talentos',
              ),
              AddAttibuteColumn(
                variable: false,
                max: 10,
                attributes: character.pericias,
                title: 'Pericias',
              ),
              AddAttibuteColumn(
                variable: false,
                max: 10,
                attributes: character.conhecimentos,
                title: 'Conhecimentos',
              ),
              AddAttibuteColumn(
                variable: false,
                max: 5,
                attributes: character.virtudes,
                title: 'Virtudes',
              ),
              AddAttibuteColumn(
                variable: true,
                max: 10,
                attributes: character.antecedentes,
                title: 'Antecedentes',
              ),
              AddAttibuteColumn(
                variable: true,
                max: 10,
                attributes: character.disciplinas,
                title: 'Disciplinas',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vampire_controller/components/add_attibute_column.dart';
import 'package:vampire_controller/components/character_description.dart';
import 'package:vampire_controller/components/custom_app_bar.dart';
import 'package:vampire_controller/model/attribute.dart';
import 'package:vampire_controller/model/character.dart';
import 'package:vampire_controller/pages/player_status.dart';
import 'package:vampire_controller/repository/shared_preferency_repository.dart';

class CharacterCreatePage extends StatefulWidget {
  Character? character;
  bool uneditable;
  CharacterCreatePage({
    super.key,
    this.character,
    this.uneditable = false,
  });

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
    anotacoes: [],
    humanidade: Attribute('Humanidade', 0),
    forcaVontade: Attribute('Força de Vontade', 0),
    forcaVontadeAtual: Attribute('forcaVontadeAtual', 0),
    pontosSangue: Attribute('Pontos de Sangue', 0),
  );

  @override
  Widget build(BuildContext context) {
    var character = widget.character ?? characterVoid;

    var appBar = CustomAppBar.create();
    if (widget.uneditable) {
      appBar.actions!.add(
        IconButton(
          onPressed: () {
            Navigator.of(context)
                .push(
              MaterialPageRoute(
                builder: (context) =>
                    PlayerStatus(character: widget.character!),
              ),
            )
                .then((e) {
              SharedPreferencyRepository.getString(Character.CHARACTERES)
                  .then((charactereListString) {
                var characterListMap =
                    jsonDecode(charactereListString) as List<dynamic>;

                final characters =
                    characterListMap.map((e) => Character.fromJson(e)).toList();

                var indexWhere = characters
                    .indexWhere((el) => el.id == widget.character!.id);

                characters[indexWhere].pontosSangue =
                    widget.character!.pontosSangue;

                characters[indexWhere].forcaVontadeAtual =
                    widget.character!.forcaVontadeAtual;

                characters[indexWhere].vitalidade =
                    widget.character!.vitalidade;

                SharedPreferencyRepository.saveString(
                    Character.CHARACTERES, jsonEncode(characters));
                setState(() {});
              });
            });
          },
          icon: Icon(
            Icons.switch_left,
          ),
        ),
      );
    }

    if (!widget.uneditable) {
      appBar.actions!.add(
        IconButton(
          onPressed: widget.uneditable
              ? () {
                  setState(() {
                    widget.uneditable = false;
                  });
                }
              : () {
                  SharedPreferencyRepository.getString(Character.CHARACTERES)
                      .then(
                    (characteresListString) {
                      List<dynamic> characteresListDynamic = jsonDecode(
                          characteresListString.isEmpty
                              ? '[]'
                              : characteresListString);

                      var list = characteresListDynamic
                          .map((e) => jsonDecode(jsonEncode(e)))
                          .toList();

                      var indexWhere =
                          list.indexWhere((c) => c['id'] == character.id);
                      if (indexWhere < 0) {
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
          icon: Icon(
            widget.uneditable ? Icons.edit : Icons.save,
          ),
        ),
      );
    }
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: appBar,
        body: SingleChildScrollView(
          child: Column(
            children: [
              CharacterDescription(
                uneditable: widget.uneditable,
                character: character,
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.fisicos,
                title: 'Fisicos',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.sociais,
                title: 'Sociais',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.mentais,
                title: 'Mentais',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.talentos,
                title: 'Talentos',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.pericias,
                title: 'Pericias',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.conhecimentos,
                title: 'Conhecimentos',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: false,
                max: 10,
                attributes: character.virtudes,
                title: 'Virtudes',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: true,
                max: 10,
                attributes: character.antecedentes,
                title: 'Antecedentes',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: true,
                max: 10,
                attributes: character.disciplinas,
                title: 'Disciplinas',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: true,
                max: 10,
                isDescridable: true,
                descridable: character.qualidades,
                title: 'Qualidades/Defeitos',
              ),
              AddAttibuteColumn(
                uneditable: widget.uneditable,
                variable: true,
                max: 10,
                isDescridable: true,
                descridable: character.rituais,
                title: 'Rituais',
              ),
              AddAttibuteColumn(
                isAnnotation: true,
                uneditable: widget.uneditable,
                variable: true,
                max: 10,
                isDescridable: true,
                descridable: character.anotacoes,
                title: 'Anotações',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vampire_controller/components/custom_app_bar.dart';
import 'package:vampire_controller/model/character.dart';
import 'package:vampire_controller/pages/character_create.dart';
import 'package:vampire_controller/pages/player_status.dart';
import 'package:vampire_controller/repository/shared_preferency_repository.dart';
import 'package:vampire_controller/utils/AppRoutes.dart';

class CharacterListPage extends StatefulWidget {
  CharacterListPage({super.key});

  @override
  State<CharacterListPage> createState() => _CharacterListPageState();
}

class _CharacterListPageState extends State<CharacterListPage> {
  List<Character> characters = [];

  Future<void> charactersList() async {
    var presfs = await SharedPreferences.getInstance();
    var charactereListString = presfs.getString(Character.CHARACTERES) ?? '[]';
    var characterListMap = jsonDecode(charactereListString) as List<dynamic>;
    setState(() {
      characters = characterListMap.map((e) => Character.fromJson(e)).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    charactersList();
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = CustomAppBar.create();
    appBar.actions!.add(
      IconButton(
        onPressed: () {
          Navigator.of(context)
              .pushNamed(AppRoutes.CREATE_CHARACTER)
              .then(_returnmentSaved);
        },
        icon: Icon(Icons.add),
      ),
    );
    return SafeArea(
      child: Scaffold(
        appBar: appBar,
        backgroundColor: Colors.white,
        body: characters.isEmpty
            ? Center(
                child: Text('Cadastre seu personagem'),
              )
            : ListView.builder(
                itemCount: characters.length,
                itemBuilder: (ctx, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    PlayerStatus(character: characters[index]),
                              ),
                            )
                                .then((e) {
                              SharedPreferencyRepository.saveString(
                                  Character.CHARACTERES,
                                  jsonEncode(characters));
                              setState(() {});
                            });
                          },
                          child: Column(
                            children: [
                              Text(
                                characters[index].nome,
                                style: TextStyle(fontSize: 20),
                              ),
                              Text(
                                characters[index].cla,
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CharacterCreatePage(
                                      uneditable: true,
                                      character: characters[index],
                                    ),
                                  ),
                                ).then(_returnmentSaved);
                              },
                              icon: Icon(Icons.visibility_outlined),
                            ),
                            IconButton(
                              onPressed: () {
                                confirmDeletedModal(context).then((confirm) {
                                  bool delete = confirm ?? false;
                                  if (delete) {
                                    characters.removeAt(index);
                                    SharedPreferencyRepository.saveString(
                                        Character.CHARACTERES,
                                        jsonEncode(characters));
                                    setState(() {});
                                  }
                                });
                              },
                              icon: Icon(Icons.delete),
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

  FutureOr<Null> _returnmentSaved(list) {
    if (list != null) {
      var newList = (list as List<dynamic>)
          .map((e) => e is Character ? e : Character.fromJson(e))
          .toList();
      setState(() {
        characters = newList;
      });
    }
  }
}

Future<bool?> confirmDeletedModal(BuildContext context) async {
  return showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Tem certeza que quer deletar'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: Text('Confirmar'),
          ),
        ],
      );
    },
  );
}

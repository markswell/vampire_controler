import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vampire_controller/components/custom_app_bar.dart';
import 'package:vampire_controller/model/attribute.dart';
import 'package:vampire_controller/model/character.dart';
import 'package:vampire_controller/model/describle.dart';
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
          var named =
              Navigator.of(context).pushNamed(AppRoutes.CREATE_CHARACTER);
          named.then((list) => setState(() {
                characters = (list as List<dynamic>)
                    .map((e) => e is Character ? e : Character.fromJson(e))
                    .toList();
              }));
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
                  return ListTile(
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.CHARACTER_STATUS),
                    title: Text(
                      characters[index].nome,
                      style: TextStyle(color: Colors.black),
                    ),
                    subtitle: Text(characters[index].cla),
                  );
                },
              ),
      ),
    );
  }
}
// List<Character> list = [
    //   Character(
    //       nome: 'Lucas',
    //       jogador: 'Markswell',
    //       cronica: 'Marcão',
    //       natureza: 'Louco',
    //       comportamento: 'Louco',
    //       conceito: 'Louco',
    //       cla: 'malk',
    //       geracao: '8ª',
    //       senhor: 'destino',
    //       talentos: [Attribute('Briga', 0), Attribute('Acuidade', 0)],
    //       prericias: [Attribute('Briga', 0), Attribute('Acuidade', 0)],
    //       conhecimentos: [Attribute('Briga', 0), Attribute('Acuidade', 0)],
    //       disciplinas: [Attribute('Briga', 0), Attribute('Acuidade', 0)],
    //       antecedentes: [Attribute('Briga', 0), Attribute('Acuidade', 0)],
    //       virtudes: [Attribute('Briga', 0), Attribute('Acuidade', 0)],
    //       qualidades: [
    //         Describle(
    //           title: 'visão aguçada',
    //           description: 'permite vc ver ao longe',
    //           location: 'livro base',
    //         ),
    //         Describle(
    //           title: 'visão aguçada',
    //           description: 'permite vc ver ao longe',
    //           location: 'livro base',
    //         ),
    //       ],
    //       defeitos: [
    //         Describle(
    //           title: 'visão aguçada',
    //           description: 'permite vc ver ao longe',
    //           location: 'livro base',
    //         ),
    //         Describle(
    //           title: 'visão aguçada',
    //           description: 'permite vc ver ao longe',
    //           location: 'livro base',
    //         ),
    //       ],
    //       rituais: [
    //         Describle(
    //           title: 'visão aguçada',
    //           description: 'permite vc ver ao longe',
    //           location: 'livro base',
    //         ),
    //         Describle(
    //           title: 'visão aguçada',
    //           description: 'permite vc ver ao longe',
    //           location: 'livro base',
    //         ),
    //       ],
    //       humanidade: Attribute('Humanidade', 0),
    //       forcaVontade: Attribute('Força de Vontade', 0),
    //       pontosSangue: Attribute('Pontos de Sangue', 0)),
    // ];
    // var encode = jsonEncode(list);
    // print(encode);
    // var decode = jsonDecode(encode);
    // SharedPreferencyRepository.saveString(Character.CHARACTERES, encode);
    // print(decode);
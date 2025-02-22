import 'dart:math';

import 'package:vampire_controller/model/attribute.dart';
import 'package:vampire_controller/model/describle.dart';
import 'package:vampire_controller/utils/AttributeUtils.dart';

class Character {
  String id;
  String imageUrl;
  String nome;
  String jogador;
  String cronica;
  String natureza;
  String comportamento;
  String conceito;
  String cla;
  String geracao;
  String senhor;
  List<Attribute> fisicos;
  List<Attribute> sociais;
  List<Attribute> mentais;
  List<Attribute> talentos;
  List<Attribute> pericias;
  List<Attribute> conhecimentos;
  List<Attribute> disciplinas;
  List<Attribute> antecedentes;
  List<Attribute> virtudes;
  List<Attribute> vitalidade;
  Attribute humanidade;
  Attribute forcaVontade;
  Attribute forcaVontadeAtual;
  Attribute pontosSangue;
  List<Describle>? qualidades;
  List<Describle>? defeitos;
  List<Describle>? rituais;
  List<Describle>? anotacoes;

  static final String CHARACTERES = 'characteres';

  Character({
    required this.id,
    this.imageUrl = '',
    this.nome = '',
    this.jogador = '',
    this.cronica = '',
    this.natureza = '',
    this.comportamento = '',
    this.conceito = '',
    this.cla = '',
    this.geracao = '',
    this.senhor = '',
    this.fisicos = const [],
    this.sociais = const [],
    this.mentais = const [],
    this.talentos = const [],
    this.pericias = const [],
    this.conhecimentos = const [],
    this.disciplinas = const [],
    this.antecedentes = const [],
    this.virtudes = const [],
    this.vitalidade = const [],
    required this.humanidade,
    required this.forcaVontade,
    required this.forcaVontadeAtual,
    required this.pontosSangue,
    this.qualidades = const [],
    this.defeitos = const [],
    this.rituais = const [],
    this.anotacoes = const [],
  }) {
    this.fisicos = fisicos.isEmpty
        ? Attributeutils.createStributes(Attributeutils.FISICOS)
        : fisicos;
    this.sociais = sociais.isEmpty
        ? Attributeutils.createStributes(Attributeutils.SOCIAIS)
        : sociais;
    this.mentais = mentais.isEmpty
        ? Attributeutils.createStributes(Attributeutils.MENTAIS)
        : mentais;
    this.talentos = talentos.isEmpty
        ? Attributeutils.createStributes(Attributeutils.TALENTOS)
        : talentos;
    this.pericias = pericias.isEmpty
        ? Attributeutils.createStributes(Attributeutils.PERICIAS)
        : pericias;
    this.conhecimentos = conhecimentos.isEmpty
        ? Attributeutils.createStributes(Attributeutils.CONECIMENTOS)
        : conhecimentos;
    this.virtudes = virtudes.isEmpty
        ? Attributeutils.createStributes(Attributeutils.VIRTUDES)
        : virtudes;
    this.vitalidade = vitalidade.isEmpty
        ? Attributeutils.createStributes(Attributeutils.VITALIDADE)
        : vitalidade;
  }

  static Character fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      imageUrl: json['imageUrl'],
      nome: json['nome'],
      jogador: json['jogador'],
      cronica: json['cronica'],
      natureza: json['natureza'],
      comportamento: json['comportamento'],
      conceito: json['conceito'],
      cla: json['cla'],
      geracao: json['geracao'],
      senhor: json['senhor'],
      fisicos: (json['fisicos'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      mentais: (json['mentais'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      sociais: (json['sociais'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      talentos: (json['talentos'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      pericias: (json['prericias'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      conhecimentos: (json['conhecimentos'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      disciplinas: (json['disciplinas'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      antecedentes: (json['antecedentes'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      virtudes: (json['virtudes'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      vitalidade: (json['vitalidade'] as List<dynamic>)
          .map((t) => Attribute.fromJson(t))
          .toList(),
      humanidade: Attribute.fromJson(json['humanidade']),
      forcaVontade: Attribute.fromJson(json['forcaVontade']),
      forcaVontadeAtual: Attribute.fromJson(json['forcaVontadeAtual']),
      pontosSangue: Attribute.fromJson(json['pontosSangue']),
      qualidades: (json['qualidades'] as List<dynamic>)
          .map((q) => Describle.fromJson(q))
          .toList(),
      defeitos: (json['defeitos'] as List<dynamic>)
          .map((q) => Describle.fromJson(q))
          .toList(),
      rituais: (json['rituais'] as List<dynamic>)
          .map((q) => Describle.fromJson(q))
          .toList(),
      anotacoes: (json['anotacoes'] as List<dynamic>)
          .map((q) => Describle.fromJson(q))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'nome': nome,
      'jogador': jogador,
      'cronica': cronica,
      'natureza': natureza,
      'comportamento': comportamento,
      'conceito': conceito,
      'cla': cla,
      'geracao': geracao,
      'senhor': senhor,
      'fisicos': fisicos,
      'sociais': sociais,
      'mentais': mentais,
      'talentos': talentos,
      'prericias': pericias,
      'conhecimentos': conhecimentos,
      'disciplinas': disciplinas,
      'antecedentes': antecedentes,
      'virtudes': virtudes,
      'vitalidade': vitalidade,
      'humanidade': humanidade,
      'forcaVontade': forcaVontade,
      'forcaVontadeAtual': forcaVontadeAtual,
      'pontosSangue': pontosSangue,
      'qualidades': qualidades,
      'defeitos': defeitos,
      'rituais': rituais,
      'anotacoes': anotacoes,
    };
  }
}
